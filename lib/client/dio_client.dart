import 'package:dio/dio.dart';

import '../interceptor/incerceptor.dart';
import '../token/token.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

final Dio dio = Dio(BaseOptions(
  connectTimeout: Duration(seconds: 10), // Connection timeout
  receiveTimeout: Duration(seconds: 30), // Receive timeout
  sendTimeout: Duration(seconds: 30), // Send timeout
));
final TokenStorage tokenstorage = TokenStorage();

// final dio = Dio();
// Add the interceptor

void setupDio() {
  dio.interceptors.add(
      AuthInterceptor(dio, tokenstorage));
}
