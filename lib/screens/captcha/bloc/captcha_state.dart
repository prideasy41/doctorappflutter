import 'package:equatable/equatable.dart';

abstract class CaptchaState extends Equatable {
  const CaptchaState();

  @override
  List<Object?> get props => [];
}

class CaptchaInitial extends CaptchaState {
  const CaptchaInitial();
}

class CaptchaLoading extends CaptchaState {
  const CaptchaLoading();
}

class CaptchaSuccess extends CaptchaState {
  const CaptchaSuccess();
}

class CaptchaLoaded extends CaptchaState {
  final String imageUrl;
  final String captchaId;

  const CaptchaLoaded(this.imageUrl, this.captchaId);

  @override
  List<Object?> get props => [imageUrl, captchaId];
}

class CaptchaFailure extends CaptchaState {
  final String error;

  const CaptchaFailure(this.error);

  @override
  List<Object?> get props => [error];
}
