import 'package:dio/dio.dart';

import '../../../client/dio_client.dart';
import '../../../const/api.dart';
import '../model/captcha_resp.dart';

class CaptchaService {
  //final Dio dio = Dio(BaseOptions(baseUrl: Kbaseurl));

  Future<Resp_Captcha> F_loadcaptach() async {
    try {
      final response = await dio.post(Kgetcaptach, data: '');

      if (response.statusCode != 200) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: 'Failed to load CAPTCHA. Status: ${response.statusCode}',
          type: DioExceptionType.badResponse,
        );
      }
      return Resp_Captcha.fromJson(response.data);
    } catch (e) {
      throw Exception("Failed to load captcha: $e");
    }
  }
}
