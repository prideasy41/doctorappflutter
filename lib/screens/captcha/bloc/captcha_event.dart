import 'package:equatable/equatable.dart';


abstract class CaptchaEvent extends Equatable {
  const CaptchaEvent();

  @override
  List<Object?> get props => [];
}

class CaptchaInitialEvent extends CaptchaEvent {}

class CaptchaLoadingEvent extends CaptchaEvent {}

class CaptchaSuccessEvent extends CaptchaEvent {}

class FetchCaptchaEvent extends CaptchaEvent {}

class CaptchaFailEvent extends CaptchaEvent {
  final String error;

  const CaptchaFailEvent(this.error);

  @override
  List<Object?> get props => [error];
}

