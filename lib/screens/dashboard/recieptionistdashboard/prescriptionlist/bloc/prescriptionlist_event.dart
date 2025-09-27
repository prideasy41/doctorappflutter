import 'package:equatable/equatable.dart';


abstract class PrescriptionlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadPrescriptionlist extends PrescriptionlistEvent{}