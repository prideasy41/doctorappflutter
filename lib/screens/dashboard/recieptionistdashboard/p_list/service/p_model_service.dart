import 'package:dio/dio.dart';
import '../model/p_list_model.dart';
import '../model/p_list_model.dart';

import '../../../../../client/dio_client.dart';
import '../../../../../const/api.dart';

class PlistService {

  Future<List<Resp_plist>> F_getuserapi() async {
    try {
      final response = await dio.post(
          Kpatient_list,
          data: {'Userid': 1}
      );

      if (response.statusCode == 200 ) {

        if (response.data is List) {
          List<dynamic> data = response.data;
          return data.map((json) => Resp_plist.fromJson(json)).toList();
        }else{
          throw Exception("Data is not array");
        }
      } else {
        throw Exception("Status code : ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching users: $e");
    }
  }
}
