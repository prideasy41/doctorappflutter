import 'package:animation_wrappers/animations/faded_slide_animation.dart';
import 'package:eazydoctor/utils/theme_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../appquanty/constSize.dart';
import '../../../../appquanty/constantcolor.dart';
import '../../../../screens/patients/list/ui/listofpatients.dart';

class Registrationpage extends StatefulWidget {
  const Registrationpage({super.key});

  @override
  State<Registrationpage> createState() => _RegistrationpageState();
}

class _RegistrationpageState extends State<Registrationpage> {

   // int _currentIndex = 0;
   //
   // final List<Widget> _pages = const [Patientlist()];

   String? selectedValue;

   /*
   final List<Widget> _pages = const [
    DashboardPage(),
    MessagesPage(),
    NotificationsPage(),
    ProfilePage(),
  ];
    */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Kwhite,
        appBar: AppBar(
          title: Text(
            "Registration",
            style: TextStyle(
                fontSize: Kh4, fontFamily: 'Jost', fontWeight: FontWeight.bold),
          ),
          backgroundColor: KdoctorHeaderBlue,
          centerTitle: true,
        ),
        body: FadedSlideAnimation(
          beginOffset: const Offset(0, 0.3),
          endOffset: const Offset(0, 0),
          slideDuration: const Duration(milliseconds: 300),
          slideCurve: Curves.linearToEaseOut,
          child: ListView(children: [
            Text(
              'Registration',
              style: context.titleLarge?.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 30),
            PE_Username(),
            const SizedBox(height: 30),
            PE_address(),
            const SizedBox(height: 30),
            PE_email(),
            const SizedBox(height: 30),
            PE_mobile(),
            const SizedBox(height: 30),
            PE_secondarymobile(),
            Text(
              'Select gender:', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            DropdownButton<String>(
              value: selectedValue,
              items: <String>['Option 1', 'Option 2', 'Option 3']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedValue = newValue!;
                });
              },
            ),
            const SizedBox(height: 30),
            PE_btn_submit(label: 'Submit')
          ]),
        ),
    );
  }

  _OnSubmit() {}

  Widget PE_Username() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your name',
      ),
    ));
  }

  Widget PE_address() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter address',
        labelText: 'Enter address',
      ),
    ));
  }

  Widget PE_mobile() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter mobile',
        labelText: 'Enter mobile',
      ),
    ));
  }

  Widget PE_secondarymobile() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter secondary mobile',
        labelText: 'Enter secondary mobile',
      ),
    ));
  }

  Widget PE_email() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter email',
        labelText: 'Enter email',
      ),
    ));
  }

  onPressed() {}

Widget PE_btn_submit(
    {required String label,
    Color backgroundColor = KdoctorHeaderBlue,
    double borderRadius = 5.0}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 20),
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onPressed,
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
