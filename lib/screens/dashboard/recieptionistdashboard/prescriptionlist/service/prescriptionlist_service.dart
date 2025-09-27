import 'dart:async';

import '../../../../../client/dio_client.dart';
import '../bloc/prescriptionlist_event.dart';
import '../bloc/prescriptionlist_state.dart';
import 'package:bloc/bloc.dart';

import '../model/prescriptionlist_model.dart';

class PrescriptionlistService {
  Future<List<Person>> onFetchLoadAppointmentlist() async {
    // Simulating API or DB call
    await Future.delayed(const Duration(seconds: 1));
    return [
      Person(id: 1,name: "Prescription 1", age: 25),
      Person(id: 2,name: "Prescription 2", age: 28),
      Person(id: 3,name: "Prescription 3", age: 24),
    ];
  }
}

