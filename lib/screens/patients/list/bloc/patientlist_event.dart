import 'package:equatable/equatable.dart';

import 'package:equatable/equatable.dart';

abstract class PatientlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadPatientlist extends PatientlistEvent {}