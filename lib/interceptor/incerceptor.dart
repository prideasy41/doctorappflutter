import 'dart:async';

import 'package:dio/dio.dart';
import 'package:eazydoctor/token/token.dart';

import '../const/api.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

import 'dart:typed_data';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final TokenStorage tokenstorage;
  bool _isRefreshing = false;
  final List<Completer<Response>> _retryQueue = [];

  AuthInterceptor(this.dio, this.tokenstorage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {

    final accessToken = await tokenstorage.F_getAccessToken();

    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final requestOptions = err.requestOptions;

    // 🔴 Handle 401 Unauthorized
    if (err.response?.statusCode == 401) {
      final refreshToken = await tokenstorage.F_getRefreshToken();

      if (refreshToken != null && refreshToken.isNotEmpty) {
        // Queue requests if already refreshing
        if (_isRefreshing) {
          final completer = Completer<Response>();
          _retryQueue.add(completer);
          return completer.future.then((r) => handler.resolve(r)).catchError((e) {
            handler.reject(e);
          });
        }

        _isRefreshing = true;

        try {
          final newAccessToken = await _refreshAccessToken(refreshToken);

          if (newAccessToken != null && newAccessToken.isNotEmpty) {
            await tokenstorage.F_saveTokens(newAccessToken, refreshToken);

            // Retry the original request
            final opts = Options(
              method: requestOptions.method,
              headers: {
                ...requestOptions.headers,
                'Authorization': 'Bearer $newAccessToken',
              },
              responseType: requestOptions.responseType,
              contentType: requestOptions.contentType,
              followRedirects: requestOptions.followRedirects,
              validateStatus: requestOptions.validateStatus,
              receiveDataWhenStatusError: requestOptions.receiveDataWhenStatusError,
              extra: requestOptions.extra,
            );

            final cloneReq = await dio.request(
              requestOptions.path,
              data: _rebuildRequestData(requestOptions),
              queryParameters: requestOptions.queryParameters,
              options: opts,
            );

            // resolve queued requests
            for (var c in _retryQueue) {
              c.complete(cloneReq);
            }
            _retryQueue.clear();

            return handler.resolve(cloneReq);
          } else {
            await tokenstorage.F_clearTokens();
            return handler.reject(err);
          }
        } catch (e) {
          print("Token refresh or retry failed: $e");
          await tokenstorage.F_clearTokens();
          return handler.reject(err);
        } finally {
          _isRefreshing = false;
        }
      } else {
        await tokenstorage.F_clearTokens();
        return handler.reject(err);
      }
    }

    // Forward other errors
    handler.next(err);
  }

  // 🔄 Rebuilds FormData safely for retries
  dynamic _rebuildRequestData(RequestOptions requestOptions) {
    final data = requestOptions.data;

    if (data is FormData && requestOptions.extra.containsKey("formDataBytes")) {
      final bytes = requestOptions.extra["formDataBytes"] as Uint8List;

      // Rebuild FormData fresh
      final newFormData = FormData();

      // Copy fields except the file
      for (final field in data.fields) {
        newFormData.fields.add(MapEntry(field.key, field.value));
      }

      // Re-add the file from fresh bytes
      for (final file in data.files) {
        newFormData.files.add(MapEntry(
          file.key,
          MultipartFile.fromBytes(
            bytes,
            filename: file.value.filename,
            contentType: file.value.contentType,
          ),
        ));
      }

      return newFormData;
    }

    // Normal JSON request
    return data;
  }

  // 🔑 Refresh token API
  Future<String?> _refreshAccessToken(String refreshToken) async {
    try {
      final response = await dio.post(
        Krefershtoken,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        print("refresh token success: ${response.data}");
        // API returns plain JWT string
        return response.data.toString();
      }
    } catch (e) {
      print("Token refresh failed: $e");
    }
    return null;
  }
}
