import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:eazydoctor/const/api.dart';

import '../../../../../client/dio_client.dart';


class PatientService {
  // final Dio dio;

  // PatientService(this.dio);

  Future<void> addPatient(FormData formData, Uint8List freshBytes) async {
    try {
      // Debugging
      // print("➡️ Submitting patient form...");
      // for (final f in formData.fields) {
      //   print("${f.key}: ${f.value}");
      // }
      // for (final f in formData.files) {
      //   print("${f.key}: filename=${f.value.filename}");
      // }

      // Attach raw bytes for possible retry
      final options = Options(extra: {"formDataBytes": freshBytes});

      final response = await dio.post(
        Kpatient_add,
        data: formData,
        options: options,
      );

      if (response.statusCode != 200) {
        throw Exception("Failed to add patient: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error adding patient: $e");
    }
  }
}