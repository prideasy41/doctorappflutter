import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../appquanty/constSize.dart';
import '../../../../../appquanty/constantcolor.dart';
import '../../../../token/token.dart';
import '../../../login/ui/login_form.dart';

// import '../../listpatient/bloc/listAppointment_bloc.dart';
// import '../../listpatient/services/appointment_list_services.dart';
// import '../../listpatient/ui/listpatient.dart';

class Settingsdashboard extends StatefulWidget {
  const Settingsdashboard({super.key});
  @override
  State<Settingsdashboard> createState() => _SettingsdashboardState();
}

class _SettingsdashboardState extends State<Settingsdashboard> {
  Future<void> _logout(BuildContext context) async {
    final tokenStorage = TokenStorage();
    await tokenStorage.F_clearTokens(); // 🔹 clear session tokens

    // Navigate to login screen (and clear back stack)
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white), // force visible
            tooltip: "Logout",
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: PE_btn_submit(
          label: "Logout",
          onPressed: () => _logout(context), // 🔹 connect button here
        ),
      ),
    );
  }

  /// 🔹 Reusable Button Widget
  Widget PE_btn_submit({
    required String label,
    required VoidCallback onPressed, // 🔹 accept callback
    Color backgroundColor = KdoctorHeaderBlue,
    double borderRadius = 5.0,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed, // 🔹 wire it here
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(color: Kwhite),
        ),
      ),
    );
  }
}
