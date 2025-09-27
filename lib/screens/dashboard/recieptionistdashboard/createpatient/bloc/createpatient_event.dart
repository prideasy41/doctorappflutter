import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';

abstract class PatientEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SubmitPatient extends PatientEvent {
  final FormData formData;
  final Uint8List freshBytes;

  SubmitPatient(this.formData,this.freshBytes);

  @override
  List<Object?> get props => [formData];
}