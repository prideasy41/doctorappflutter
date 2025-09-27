//import 'package:new_eazydoctor_app/app_config/local_data_source.dart';
import '../../../../../client/dio_client.dart';
import '../../../../../const/api.dart';
import '../model/appointmentlist_resp.dart';

class AppointmentlistService {

  Future<List<IRes_sectionlist_recieptionistappointment>> F_getuserapi() async {
    try {
      //final int? Userid =await LocalDataSource().getUserid();
      final response = await dio.post(
        appointment_listdetail,
        data: {'Userid': 1, 'DWM': 'WEEK'},
      );

      if (response.statusCode == 200) {

        if (response.data is List) {
          List<dynamic> data = response.data;
          return data
              .map((json) => IRes_sectionlist_recieptionistappointment.fromJson(json))
              .toList();
        } else {
          throw Exception("Data is not array");
        }
      } else {
        throw Exception("Status code : ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching Appointments: $e");
    }
  }
}
