import 'package:equatable/equatable.dart';
import '../model/patientlist_resp.dart';

abstract class PatientlistState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PatientlistInitial extends PatientlistState {}

class PatientlistLoading extends PatientlistState {}

class PatientlistLoaded extends PatientlistState {
  final List<Resp_patientlist> patientlist;
  PatientlistLoaded(this.patientlist);

  @override
  List<Object?> get props => [patientlist];
}

class PatientlistLoadFailure extends PatientlistState {
  final String message;
  PatientlistLoadFailure(this.message);

  @override
  List<Object?> get props => [message];
}


