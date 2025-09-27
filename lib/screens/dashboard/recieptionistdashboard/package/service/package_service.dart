import 'package:dio/dio.dart';
// import '../model/patientlist_resp.dart';

import '../../../../../client/dio_client.dart';
import '../../../../../const/api.dart';

class PackageService {

  // Future<bool> F_getuserapi() async {
  //   try {
  //     final response = await dio.post(
  //         Kpatient_add,
  //         data: {'Userid': 1}
  //     );
  //
  //     if (response.statusCode == 200 ) {
  //       if (response.data is bool) {
  //         // List<dynamic> data = response.data;
  //         // return data.map((json) => Resp_patientlist.fromJson(json)).toList();
  //       }else{
  //         throw Exception("Data is not array");
  //       }
  //     } else {
  //       throw Exception("Status code : ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception("Error fetching users: $e");
  //   }
  // }
}
