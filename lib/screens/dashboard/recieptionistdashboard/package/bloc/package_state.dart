abstract class RegistrationState{}

class RegistrationInitiate extends RegistrationState{}

class RegistrationLoading extends RegistrationState{}

class RegistrationSuccess extends RegistrationState{
  final String message;
  RegistrationSuccess(this.message);
}

class RegistrationFailed extends RegistrationState{
  final String error;
  RegistrationFailed(this.error);
}