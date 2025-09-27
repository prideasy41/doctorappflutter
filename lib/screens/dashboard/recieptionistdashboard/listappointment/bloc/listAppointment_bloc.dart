import 'dart:async';

import 'package:bloc/bloc.dart';
import '../bloc/listAppointment_event.dart';
import '../bloc/listAppointment_state.dart';
import '../model/appointmentlist_resp.dart';
import '../services/appointment_list_services.dart';


class AppointmentListBloc extends Bloc<AppointmentlistEvent, AppointmenlistState>{
  final AppointmentlistService appointmentListService;

  AppointmentListBloc(this.appointmentListService) :
        super(AppointmenlistInitial()){
    on<LoadAppointmentlist>(_onFetchLoadAppointmentlist);
  }

  FutureOr<void> _onFetchLoadAppointmentlist(
      LoadAppointmentlist event,
      Emitter<AppointmenlistState> emit)async {
    emit(AppointmenlistLoading());

    try{
      final List<IRes_sectionlist_recieptionistappointment> datalist =
      await appointmentListService.F_getuserapi();

      emit(AppointmenlistLoaded(datalist));
    } catch (e) {
      emit(AppointmenlistLoadFailure(e.toString()));
    }


  }
}