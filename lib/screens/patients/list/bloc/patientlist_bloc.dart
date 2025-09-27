// --- patientlist_bloc.dart ---
// ... imports ...

import 'package:bloc/bloc.dart';
import '../bloc/patientlist_event.dart';
import '../bloc/patientlist_state.dart';

import '../model/patientlist_resp.dart';
import '../service/patientlist_service.dart';

class PatientlistBloc extends Bloc<PatientlistEvent, PatientlistState> {
  final PatientlistService patientlistservice; // Inject the UserService

  PatientlistBloc(this.patientlistservice) : super(PatientlistInitial()) {
    on<LoadPatientlist>(_onFetchAllPatientlistRequested);
  }

  Future<void> _onFetchAllPatientlistRequested(
    LoadPatientlist event,
    Emitter<PatientlistState> emit,
  ) async {
    emit(PatientlistLoading());

    try {
      final List<Resp_patientlist> patientlist = await patientlistservice.F_getuserapi();
      emit(PatientlistLoaded(patientlist));
    } catch (e) {
      emit(PatientlistLoadFailure(e.toString()));
    }
  }
}
