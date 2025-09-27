import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/createpatient_event.dart';
import '../bloc/createpatient_state.dart';
import '../service/createpatient_service.dart';


class PatientBloc extends Bloc<PatientEvent, PatientState> {
  final PatientService service;

  PatientBloc(this.service) : super(PatientInitial()) {
    on<SubmitPatient>(_onSubmitPatient);
  }

  Future<void> _onSubmitPatient(
      SubmitPatient event,
      Emitter<PatientState> emit,
      ) async {
    emit(PatientLoading());
    try {
      await service.addPatient(event.formData, event.freshBytes);
      emit(PatientSubmissionSuccess());
    } catch (e) {
      emit(PatientSubmissionFailure(e.toString()));
    }
  }
}