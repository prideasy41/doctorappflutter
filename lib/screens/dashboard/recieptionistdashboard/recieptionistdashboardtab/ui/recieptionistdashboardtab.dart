import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/prescriptionlist/bloc/prescriptionlist_bloc.dart';
import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/prescriptionlist/service/prescriptionlist_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../appquanty/constSize.dart';
import '../../../../../appquanty/constantcolor.dart';
import '../../../../patients/list/service/patientlist_service.dart';
import '../../../recieptionistdashboard/listappointment/bloc/listAppointment_bloc.dart';
import '../../../recieptionistdashboard/listappointment/services/appointment_list_services.dart';

import '../../listappointment/ui/listappointment.dart';
import '../../createappointment/ui/createappointment.dart';
import '../../../../patients/list/ui/listofpatients.dart';
import '../../../../prescription/createprescription/ui/createprescription.dart';
import '../../../settings/ui/settings.dart';
import '../../p_list/bloc/p_list_bloc.dart';
import '../../p_list/service/p_model_service.dart';
import '../../p_list/ui/p_list.dart';
import '../../prescriptionlist/ui/prescriptionlist.dart';

class Recieptionistdashboardtab extends StatefulWidget {
  const Recieptionistdashboardtab({super.key});
  @override
  State<Recieptionistdashboardtab> createState() => _RecieptionistdashboardtabState();
}

class _RecieptionistdashboardtabState extends State<Recieptionistdashboardtab> {

  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {

    super.initState();

    _pages.addAll([
      // AppointmentListPage(),

      BlocProvider<PlistBloc>(
        create: (context) => PlistBloc(PlistService()),
        child: Plist(),
      ),
      // AppointmentListPage(),
      // Prescriptionpage(),
      // BlocProvider(
      //   create: (_) => PatientlistBloc(PatientlistService()),
      //   child: const Patientlist(),
      // ),
      // Appointmentpage(),
      BlocProvider<AppointmentListBloc>(
        create: (context) => AppointmentListBloc(AppointmentlistService()),
        child: AppointmentListPage(),
      ),
      BlocProvider<PrescriptionlistBloc>(
        create: (context) => PrescriptionlistBloc(PrescriptionlistService()),
        child: PrescriptionlistPage(),
      ),
      // BlocProvider<>(
      //   create: (context) => PrescriptionListBloc(PrescriptionlistService())
      //     ..add(LoadPrescriptionlist()), // load immediately
      //   child: YourScreen(),
      // ),
      // BlocProvider<PrescriptionListBloc>(
      //   create: (context) => PrescriptionListBloc(PrescriptionlistService()),
      //   child: PrescriptionlistPage(),
      // ),
      Settingsdashboard(),
    ]);
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return "Patient List";
      case 1:
        return "Payment";
      case 2:
        return "Prescription list";
      case 3:
        return "Exercise";
      case 4:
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
            icon: Icon(Icons.dashboard),
            label: "Appointment list",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Prescription list",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Collection",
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