// --- patientlist_bloc.dart ---
// ... imports ...

import 'package:bloc/bloc.dart';
import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/prescriptionlist/bloc/prescriptionlist_event.dart';
import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/prescriptionlist/bloc/prescriptionlist_state.dart';

import '../model/prescriptionlist_model.dart';
import '../service/prescriptionlist_service.dart';

class PrescriptionlistBloc extends Bloc<PrescriptionlistEvent, PrescriptionlistState> {
  final PrescriptionlistService patientlistservice; // Inject the UserService

  PrescriptionlistBloc(this.patientlistservice) : super(PrescriptionlistInitial()) {
    on<LoadPrescriptionlist>(_onFetchAllPatientlistRequested);
  }

  Future<void> _onFetchAllPatientlistRequested(
      LoadPrescriptionlist event,
      Emitter<PrescriptionlistState> emit,
      ) async {
    emit(PrescriptionlistLoading());

    try {
      final List<Person> patientlist = await patientlistservice.onFetchLoadAppointmentlist();
      emit(PrescriptionlistLoaded(patientlist));
    } catch (e) {
      emit(PrescriptionlistLoadFailure(e.toString()));
    }
  }
}
