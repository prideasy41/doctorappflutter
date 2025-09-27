import '../bloc/package_state.dart';
import '../bloc/package_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/package_service.dart';

class PatientBloc extends Bloc<PackageEvent,RegistrationState>{

  final PackageService registrationservice; // Inject the UserService

  PatientBloc(this.registrationservice) : super(RegistrationInitiate()) {
    on<LoadPackage>(_onFetchAllPatientlistRequested);
  }

  Future<void> _onFetchAllPatientlistRequested(
      PackageEvent event,
      Emitter<RegistrationState> emit,
      ) async {
    emit(RegistrationLoading());

    try {
      //final List<Resp_patientlist> users = await registrationservice.F_getuserapi();
      // emit(PatientlistLoaded(users));
    } catch (e) {
      // emit(PatientlistLoadFailure(e.toString()));
    }
  }
}