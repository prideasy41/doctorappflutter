import 'package:equatable/equatable.dart';


abstract class AppointmentlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadAppointmentlist extends AppointmentlistEvent{}