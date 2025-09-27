import 'package:equatable/equatable.dart';


abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequestedEvent extends LoginEvent {
  final String Loginname;
  final String Passwords;
  final String Capcachid;
  final String Valuesdata;

  const LoginRequestedEvent({
    required this.Loginname,
    required this.Passwords,
    required this.Capcachid,
    required this.Valuesdata,
  });

  @override
  List<Object?> get props => [Loginname, Passwords, Capcachid, Valuesdata];
}

class LoginSuccessEvent extends LoginEvent {}

class LoginFailEvent extends LoginEvent {
  final String error;

  const LoginFailEvent(this.error);

  @override
  List<Object?> get props => [error];
}


