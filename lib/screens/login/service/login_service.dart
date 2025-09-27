import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../client/dio_client.dart';
import '../../../const/api.dart';
import '../../../token/token.dart';
import '../model/login_req.dart';
import '../model/login_resp.dart';

class LoginService {
  //final Dio dio = Dio(BaseOptions(baseUrl: Kbaseurl));

  Future<Resp_login> F_Postloginapi(Req_login jsonin) async {
    try {
      // print('Request body: ${jsonEncode(jsonin.toJson())}');

      final response = await dio.post(Kloginurl, data: jsonin.toJson());

      // print('Response status: ${response.statusCode}');

      if (response.statusCode != 200) {
        throw Exception('Login failed: ${response.statusCode}');
      }

      return Resp_login.fromJson(response.data);
    } catch (e) {
      print("error : $e ");
      throw Exception("Failed login service : $e");
    }
  }
}
