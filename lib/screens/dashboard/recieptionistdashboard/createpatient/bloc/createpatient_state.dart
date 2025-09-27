import 'package:equatable/equatable.dart';

abstract class PatientState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PatientInitial extends PatientState {}

class PatientLoading extends PatientState {}

class PatientSubmissionSuccess extends PatientState {}

class PatientSubmissionFailure extends PatientState {
  final String message;

  PatientSubmissionFailure(this.message);

  @override
  List<Object?> get props => [message];
}
