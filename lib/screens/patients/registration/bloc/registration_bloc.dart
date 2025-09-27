import '../bloc/registration_state.dart';
import '../bloc/registration_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/registration_service.dart';

class RegistrationBloc extends Bloc<RegistrationEvent,RegistrationState>{

  final RegistrationService registrationservice; // Inject the UserService

  RegistrationBloc(this.registrationservice) : super(RegistrationInitiate()) {
    on<LoadRegistration>(_onFetchAllPatientlistRequested);
  }

  Future<void> _onFetchAllPatientlistRequested(
      RegistrationEvent event,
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