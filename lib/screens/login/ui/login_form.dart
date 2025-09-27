import 'dart:convert';

import 'package:eazydoctor/screens/dashboard/exercisedashboard/exercisedashboardtab/ui/exercisedashboardtab.dart';
import 'package:eazydoctor/screens/dashboard/therapydashboard/therapydashboardtab/ui/therapydashboardtab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../../auth/auth_bloc.dart';
import '../../../auth/auth_state.dart';
import '../../captcha/bloc/captcha_bloc.dart';
import '../../captcha/bloc/captcha_event.dart';
import '../../captcha/bloc/captcha_state.dart';
import '../../dashboard/doctordashboard/doctordashboardtab/ui/doctordashboardtab.dart';
import '../../dashboard/recieptionistdashboard/recieptionistdashboardtab/ui/recieptionistdashboardtab.dart';
import '../../home/ui/home.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart'; // Make sure LoginRequested event is defined here
import 'package:shared_preferences/shared_preferences.dart';

import '../model/login_resp.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Keep the GlobalKey for the Form
  final _formKey = GlobalKey<FormState>();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _captchaController = TextEditingController();
  String? _currentCaptchaId = '';

  Future<void> saveLoginData(Resp_login user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userType', user.Usertype);
  }

  void _onSubmitEvent() {
    if (!_formKey.currentState!.validate()) {
      return; // Stop if form is invalid
    }
    // If the form is valid, dispatch the event
    context.read<LoginBloc>().add(
          LoginRequestedEvent(
            // Loginname: int.tryParse(_mobileController.text.trim()) ?? 0,
            Loginname: _mobileController.text.trim(),
            Passwords: _passwordController.text.trim(),
            Capcachid: _currentCaptchaId ?? '',
            Valuesdata: _captchaController.text.trim(),
          ),
        );
  }

  Future<void> testInternet(BuildContext context) async {
    var response = await http.get(Uri.parse("https://google.com"));

    // Show alert with status code
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Internet Test"),
        content: Text("Status code: ${response.statusCode}"),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadCaptcha();
    });
  }

  void loadCaptcha() {
    context.read<CaptchaBloc>().add(FetchCaptchaEvent());
    _captchaController.clear();
  }

  @override
  void dispose() {
    // Dispose controllers when the widget is removed from the widget tree
    // _mobileController.dispose();
    //  _passwordController.dispose();
    // _captchaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: MultiBlocListener(
        listeners: [
          BlocListener<AuthBloc, AuthState>(
            listener: (context, authState) {
              // This listener can handle broader authentication changes,
              // e.g. if the user is already authenticated when opening the app,
              // or if a token expires globally.
              if (authState is AuthFailState) {
                // General Auth Failure
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Auth Error: ${authState.message}")),
                );

                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
          ),
          BlocListener<LoginBloc, LoginState>(
            // Listen specifically to LoginBloc
            listener: (context, loginState) {
              if (loginState is LoginLoading) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Logging in..."),
                  ), // Simple feedback
                );
              } else if (loginState is LoginSuccess) {
                ScaffoldMessenger.of(
                  context,
                ).removeCurrentSnackBar(); // Remove loading message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Login Successful!")),
                );

                final user = loginState.user;

                saveLoginData(user);

                if (user.Usertype == 'DOCTOR') {
                  Navigator.pushReplacement(
                    context,
                    // MaterialPageRoute(builder: (_) => const Homepage()),
                    MaterialPageRoute(builder: (_) => Doctordashboardtab()),
                  );
                } else if (user.Usertype == 'RECEPTIONIST') {
                  Navigator.pushReplacement(
                    context,
                    // MaterialPageRoute(builder: (_) => const Homepage()),
                    MaterialPageRoute(
                        builder: (_) => Recieptionistdashboardtab()),
                  );
                } else if (user.Usertype == 'EXERCISE') {
                  Navigator.pushReplacement(
                    context,
                    // MaterialPageRoute(builder: (_) => const Homepage()),
                    MaterialPageRoute(builder: (_) => Exercisedashboardtab()),
                  );
                } else if (user.Usertype == 'THERAPIST') {
                  Navigator.pushReplacement(
                    context,
                    // MaterialPageRoute(builder: (_) => const Homepage()),
                    MaterialPageRoute(builder: (_) => Therapydashboardtab()),
                  );
                } else {
                  Navigator.pushReplacement(
                    context,
                    // MaterialPageRoute(builder: (_) => const Homepage()),
                    MaterialPageRoute(
                        builder: (context) => Homepage(data: 'Some data')),
                  );
                }
              } else if (loginState is LoginFailure) {
                ScaffoldMessenger.of(
                  context,
                ).removeCurrentSnackBar(); // Remove loading message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Login Failed: ${loginState.error}")),
                );
                // Refresh CAPTCHA on login failure
                loadCaptcha();
              }
            },
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          // 3. Wrap your Column with a Form widget
          child: Form(
            key: _formKey, // Assign the GlobalKey to the Form
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              // Optional: Center content
              children: [
                // 4. Change TextField to TextFormField
                TextFormField(
                  controller: _mobileController,
                  decoration: const InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(), // Optional: add a border
                  ),
                  // 5. Add validator for Username
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your username';
                    }

                    return null; // Return null if the input is valid
                  },
                  textInputAction:
                      TextInputAction.next, // Move focus to next field
                ),
                const SizedBox(height: 16), // Adjusted spacing
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(), // Optional: add a border
                  ),
                  obscureText: true,
                  // 6. Add validator for Password
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length <= 4) {
                      //return 'Password must be at least 6 characters';
                    }
                    return null; // Return null if the input is valid
                  },
                  textInputAction: TextInputAction.done,
                  // Submit form on done
                  onFieldSubmitted: (_) =>
                      _onSubmitEvent(), // Optional: submit on done
                ),
                const SizedBox(height: 24), // Adjusted spacing
                PE_captcha(),
                const SizedBox(height: 24), // Adjusted spacing
                ElevatedButton(
                  onPressed: _onSubmitEvent,
                  style: ElevatedButton.styleFrom(
                    // Optional: Style the button
                    minimumSize: const Size(
                      double.infinity,
                      48,
                    ), // Make button wider
                  ),
                  child: const Text("Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget ss() {
    // return(ElevatedButton(
    //   onPressed: () => testInternet(context),
    //   child: const Text("Check Internet"),
    // ),
    // );
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => testInternet(context),
        child: const Text("Check Internet"),
      ),
    );
  }

  Widget PE_captcha() {
    return BlocBuilder<CaptchaBloc, CaptchaState>(
      builder: (context, state) {
        if (state is CaptchaLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0),
            child: CircularProgressIndicator(),
          );
        } else if (state is CaptchaLoaded) {
          _currentCaptchaId = state.captchaId; // Store for submission
          return Column(
            children: [
              // Image.memory(
              //   base64Decode(state.imageUrl), // if API gives base64
              //   height: 100,
              // ),

              Text("Captcha ID: ${state.captchaId}"),
              if (state.imageUrl != null)
                Image.memory(
                  base64Decode(state.imageUrl),
                  height: 100,
                  width: 200,
                ),
              //   Padding(
              //     padding: const EdgeInsets.symmetric(vertical: 8.0),
              //     child: Image.network(
              //       state.imageUrl!,
              //       height: 60,
              //       errorBuilder: (context, error, stackTrace) {
              //         return const Text('Error loading image');
              //       },
              //     ),
              //   ),
              TextFormField(
                controller: _captchaController,
                decoration: const InputDecoration(
                  labelText: "Enter CAPTCHA",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the CAPTCHA text';
                  }
                  return null;
                },
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _onSubmitEvent(),
              ),
              TextButton.icon(
                icon: const Icon(Icons.refresh, size: 20),
                label: const Text('Refresh CAPTCHA'),
                onPressed: loadCaptcha,
              ),
            ],
          );
        } else if (state is CaptchaFailure) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              children: [
                Text(
                  state.error,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                TextButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry CAPTCHA'),
                  onPressed: loadCaptcha,
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink(); // Initial state or unhandled
      },
    );
  }
}
