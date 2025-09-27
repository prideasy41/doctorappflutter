import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../appquanty/constSize.dart';
import '../../../../../appquanty/constantcolor.dart';
import '../../../recieptionistdashboard/p_list/ui/p_list.dart';
import '../../../recieptionistdashboard/p_list/bloc/p_list_bloc.dart';
import '../../../recieptionistdashboard/p_list/service/p_model_service.dart';

import '../../exercise/ui/exercise.dart';
import '../../../../patients/list/service/patientlist_service.dart';
import '../../../../patients/list/ui/listofpatients.dart';
import '../../../../prescription/createprescription/ui/createprescription.dart';
import '../../../settings/ui/settings.dart';
// import '../../p_list/bloc/p_list_bloc.dart';
// import '../../p_list/service/p_model_service.dart';
// import '../../p_list/ui/p_list.dart';

class Exercisedashboardtab extends StatefulWidget {
  const Exercisedashboardtab({super.key});
  @override
  State<Exercisedashboardtab> createState() => _ExercisedashboardtabtabState();
}

class _ExercisedashboardtabtabState extends State<Exercisedashboardtab> {

  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {

    super.initState();

    _pages.addAll([
      // AppointmentListPage(),

      // Exercisepage(),

      // BlocProvider<PlistBloc>(
      //   create: (context) => PlistBloc(PlistService()),
      //   child: P_exerciselist(),
      // ),
      // AppointmentListPage(),
      // Prescriptionpage(),
      // BlocProvider(
      //   create: (_) => PatientlistBloc(PatientlistService()),
      //   child: const Patientlist(),
      // ),
      // Appointmentpage(),
      BlocProvider<PlistBloc>(
        create: (context) => PlistBloc(PlistService()),
        child: Plist(),
      ),
      Settingsdashboard(),
    ]);
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return "Patient List";
      case 1:
        return "Settings";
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
        // children: [
        //   // 👇 Wrap only Patientlist with BlocProvider
        //   BlocProvider(
        //     create: (_) => PlistBloc(PlistService()),
        //     child: Builder(
        //       builder: (context) {
        //         return Patientlist(); // this will now find the bloc
        //       },
        //     ),
        //   ),
        //   Appointmentpage(),
        //   Settingsdashboard(),
        // ],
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
            label: "Patient list",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}