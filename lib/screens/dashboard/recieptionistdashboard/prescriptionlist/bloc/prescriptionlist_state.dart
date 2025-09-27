import 'package:equatable/equatable.dart';
import '../model/prescriptionlist_model.dart';

abstract class PrescriptionlistState {}

class PrescriptionlistInitial extends PrescriptionlistState {}

class PrescriptionlistLoading extends PrescriptionlistState {}

class PrescriptionlistLoaded extends PrescriptionlistState {
  final List<Person> appointmentlist;
  PrescriptionlistLoaded(this.appointmentlist);
}

class PrescriptionlistLoadFailure extends PrescriptionlistState {
  final String message;
  PrescriptionlistLoadFailure(this.message);
}
