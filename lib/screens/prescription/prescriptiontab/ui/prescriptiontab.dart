import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../reciept/ui/reciept.dart';
import '../../createprescription/ui/createprescription.dart';
import '../../prescriptionlist/ui/prescriptionlist.dart';
import '../../prescriptiontab/ui/prescriptiontab.dart';
// import '../../list/bloc/patientlist_bloc.dart';
// import '../../list/service/patientlist_service.dart';

class Prescriptiontabpage extends StatefulWidget {
  const Prescriptiontabpage({super.key});
  @override
  State<Prescriptiontabpage> createState() => _PrescriptiontabpageState();
}

class _PrescriptiontabpageState extends State<Prescriptiontabpage> {

  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {

    super.initState();

    _pages.addAll([
   //   Prescriptionpage(),
      Prescriptionlistpage(),
      // BlocProvider(
      //   create: (_) => Patientli
      //
      //   stBloc(PatientlistService()),
      //   child: const Patientlist(),
      // ),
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