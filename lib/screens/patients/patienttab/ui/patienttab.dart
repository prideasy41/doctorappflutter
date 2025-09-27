import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../reciept/ui/reciept.dart';
import '../../list/ui/listofpatients.dart';
import '../../registration/ui/Registration.dart';
import '../../list/bloc/patientlist_bloc.dart';
import '../../list/service/patientlist_service.dart';

class Patienttabpage extends StatefulWidget {
  const Patienttabpage({super.key});
  @override
  State<Patienttabpage> createState() => _PatienttabpageState();
}

class _PatienttabpageState extends State<Patienttabpage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {

    super.initState();

    _pages.addAll([
      Registrationpage(),
      BlocProvider(
        create: (_) => PatientlistBloc(PatientlistService()),
        child: const Patientlist(),
      ),
    ]);
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return "Create";
      case 1:
        return "List";
      default:
        return "Home";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle(_currentIndex)),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Create",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "List",
          ),
        ],
      ),
    );
  }
}