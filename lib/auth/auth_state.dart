import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
}

class AuthInitialState extends AuthState {
  @override
  List<Object> get props => [];
}

class AuthenticatedState extends AuthState {
  final String accessToken;
  const AuthenticatedState(this.accessToken);

  @override
  List<Object> get props => [accessToken];
}

class UnauthenticatedState extends AuthState {
  @override
  List<Object> get props => [];
}

class AuthFailState extends AuthState {
  final String message;
  const AuthFailState(this.message);

  @override
  List<Object> get props => [message];
}
