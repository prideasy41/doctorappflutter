import 'package:equatable/equatable.dart';

import 'package:equatable/equatable.dart';

abstract class PlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadPlist extends PlistEvent {}