import 'package:equatable/equatable.dart';

import '../model/appointmentlist_resp.dart';

abstract class AppointmenlistState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AppointmenlistInitial extends AppointmenlistState {}

class AppointmenlistLoading extends AppointmenlistState {}

class AppointmenlistLoaded extends AppointmenlistState {
  final List<IRes_sectionlist_recieptionistappointment> appointmentlist;

  AppointmenlistLoaded(this.appointmentlist);

  @override
  List<Object?> get props => [appointmentlist];
}

class AppointmenlistLoadFailure extends AppointmenlistState {
  final String message;

  AppointmenlistLoadFailure(this.message);
}
