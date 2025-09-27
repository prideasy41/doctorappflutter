import 'package:eazydoctor/screens/login/service/login_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/auth_bloc.dart';
import '../../../store/store.dart';
import '../../../token/token.dart';
import '../model/login_req.dart';
import '../model/login_resp.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final TokenStorage tokenstorage;
  final AuthBloc authBloc;
  final LoginService loginservice;

  final StoreStorage storestorage;

  LoginBloc(this.authBloc, this.loginservice,this.tokenstorage,this.storestorage) : super(LoginInitial()) {
    on<LoginRequestedEvent>(F_PostloginApi);
  }

  Future<void> F_PostloginApi( // Consider renaming to _onLoginRequested
      LoginRequestedEvent event,
      Emitter<LoginState> emit,
      ) async {
    // emit(LoginInitial()); // Emitting LoginInitial here might clear UI too soon.
    // It's usually better to emit LoginLoading.
    emit(LoginLoading()); // Indicate that a login attempt is in progress

    try {
      final req_login = Req_login(
        // mobileno: event.mobileno, // Assuming mobileno in event is already an int
        // If event.mobileno is a String from a TextField, you need to parse it:
        Loginname: event.Loginname.trim(),// Assuming username is mobileno string
        Passwords: event.Passwords.trim(),
        Capcachid: event.Capcachid.trim(),
        Valuesdata: event.Valuesdata.trim(),
      );

      final Resp_login response = await loginservice.F_Postloginapi(req_login);

      //print("Login API Response: ${response.toJson()}"); // Or however you want to log it

      if (response.AccessToken != null && response.AccessToken.isNotEmpty &&
          response.RefreshToken != null && response.RefreshToken.isNotEmpty) {

        await tokenstorage.F_saveTokens(
          response.AccessToken,
          response.RefreshToken,
        );


        // Potentially notify AuthBloc here
        // authBloc.add(UserLoggedIn(token: response.accesstoken));
        // emit(LoginSuccess(response.AccessToken, user: response));

        emit(LoginSuccess(
          response.AccessToken,
          response,
        ));
      } else {
        // This case means the API call was 'successful' (no exception thrown)
        // but the response didn't contain the expected tokens.
        print("Login Warning: Tokens missing in API response.");
        emit(const LoginFailure("Login successful, but token was not provided. Please try again."));
      }
    }
    catch (e, stackTrace) { // General catch block for any other exceptions
      print("LoginBloc Generic Exception Type: ${e.runtimeType}");
      print("LoginBloc Generic Exception: $e");
      print("LoginBloc Generic StackTrace: $stackTrace");
      emit(LoginFailure("An unexpected error occurred: ${e.toString()}"));
    }
  }
}
