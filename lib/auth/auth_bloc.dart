import 'package:flutter_bloc/flutter_bloc.dart';
import '../token/token.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final TokenStorage tokenstorage;

  AuthBloc(this.tokenstorage) : super(AuthInitialState()) {
    on<CheckAuthStatusEvent>(F_OnAuth);
    on<LogoutRequested>(F_OnLogout);
  }

  Future<void> F_OnAuth(event, emit) async {

    final accessToken = await tokenstorage.F_getAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      emit(AuthenticatedState(accessToken));
    } else {
      emit(UnauthenticatedState());
    }
  }

  Future<void> F_OnLogout(event, emit) async {
    await tokenstorage.F_clearTokens();
    emit(UnauthenticatedState());
  }

}
