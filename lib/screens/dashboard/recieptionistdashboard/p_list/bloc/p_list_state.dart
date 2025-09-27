import 'package:equatable/equatable.dart';
import '../model/p_list_model.dart';
import '../model/p_list_model.dart';

abstract class PlistState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PlistInitial extends PlistState {}

class PlistLoading extends PlistState {}

class PlistLoaded extends PlistState {
  final List<Resp_plist> patientlist;
  PlistLoaded(this.patientlist);

  @override
  List<Object?> get props => [patientlist];
}

class PlistLoadFailure extends PlistState {
  final String message;
  PlistLoadFailure(this.message);

  @override
  List<Object?> get props => [message];
}


