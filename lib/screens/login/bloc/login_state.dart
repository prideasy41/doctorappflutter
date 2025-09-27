import 'package:equatable/equatable.dart';

import '../model/login_resp.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String accessToken;

  final Resp_login user;

  const LoginSuccess(this.accessToken,this.user);

  @override
  List<Object?> get props => [accessToken];
}

class LoginFailure extends LoginState {
  final String error;

  const LoginFailure(this.error);
  @override
  List<Object?> get props => [error];
}
