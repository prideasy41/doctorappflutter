import 'package:eazydoctor/screens/captcha/bloc/captcha_bloc.dart';
import 'package:eazydoctor/screens/captcha/bloc/captcha_event.dart';
import 'package:eazydoctor/screens/captcha/service/captcha_service.dart';
import 'package:eazydoctor/screens/dashboard/doctordashboard/doctordashboardtab/ui/doctordashboardtab.dart';
import 'package:eazydoctor/screens/login/bloc/login_bloc.dart';
import 'package:eazydoctor/screens/login/service/login_service.dart';
import 'package:eazydoctor/screens/login/ui/login_form.dart';
import 'package:eazydoctor/store/store.dart';
import 'package:eazydoctor/token/token.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eazydoctor/screens/login/ui/Signinpage.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'app_config/theme_cubit.dart';
import 'package:eazydoctor/store/theme_store.g/theme_store.dart';

import 'auth/auth_bloc.dart';
import 'auth/auth_event.dart';
import 'auth/auth_state.dart';
import 'client/dio_client.dart';

ThemeStore store = ThemeStore();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDio();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(TokenStorage())..add(CheckAuthStatusEvent()),
        ),
        BlocProvider(
          create: (context) => LoginBloc(
            context.read<AuthBloc>(), LoginService(),TokenStorage(),StoreStorage()
          ),
        ),
        BlocProvider<CaptchaBloc>( // Add CaptchaBloc provider
          create: (context) => CaptchaBloc(CaptchaService())..add(FetchCaptchaEvent()), // Pass service & fetch initially
        ),
      ],

      child: MaterialApp(
        title: 'eazydoctor',
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthenticatedState) {
              return Doctordashboardtab();
              // return BlocProvider(
              //   //create: (_) => UserBloc(UserService()), // pass service once
              //   child: HomeScreen(),
              // );
            } else if (state is UnauthenticatedState || state is AuthFailState) {
              return const LoginScreen();
            }
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}
