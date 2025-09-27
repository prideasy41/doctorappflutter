// --- patientlist_bloc.dart ---
// ... imports ...

import 'package:bloc/bloc.dart';
import '../bloc/p_list_event.dart';
import '../bloc/p_list_state.dart';

import '../model/p_list_model.dart';
import '../service/p_model_service.dart';

class PlistBloc extends Bloc<PlistEvent, PlistState> {
  final PlistService patientlistservice; // Inject the UserService

  PlistBloc(this.patientlistservice) : super(PlistInitial()) {
    on<LoadPlist>(_onFetchAllPatientlistRequested);
  }

  Future<void> _onFetchAllPatientlistRequested(
      LoadPlist event,
      Emitter<PlistState> emit,
      ) async {
    emit(PlistLoading());

    try {
      final List<Resp_plist> patientlist = await patientlistservice.F_getuserapi();
      emit(PlistLoaded(patientlist));
    } catch (e) {
      emit(PlistLoadFailure(e.toString()));
    }
  }
}
