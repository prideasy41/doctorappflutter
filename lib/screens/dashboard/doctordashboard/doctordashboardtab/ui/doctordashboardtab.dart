import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../appquanty/constSize.dart';
import '../../../../../appquanty/constantcolor.dart';
import '../../../../patients/list/ui/listofpatients.dart';
import '../../../../prescription/createprescription/ui/createprescription.dart';
import '../../../settings/ui/settings.dart';
// import '../../listappointment/bloc/listAppointment_bloc.dart';
import '../../../recieptionistdashboard/listappointment/bloc/listAppointment_bloc.dart';
import '../../../recieptionistdashboard/listappointment/services/appointment_list_services.dart';
import '../../../recieptionistdashboard/listappointment/ui/listappointment.dart';

// import '../../listappointment/services/appointment_list_services.dart';
// import '../../listappointment/ui/listappointment.dart';

class Doctordashboardtab extends StatefulWidget {
  const Doctordashboardtab({super.key});
  @override
  State<Doctordashboardtab> createState() => _DoctordashboardtabState();
}

class _DoctordashboardtabState extends State<Doctordashboardtab> {

  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {

    super.initState();

    _pages.addAll([
      // AppointmentListPage(),

      BlocProvider<AppointmentListBloc>(
        create: (context) => AppointmentListBloc(AppointmentlistService()),
        child: AppointmentListPage(),
      ),
      Settingsdashboard()
      // AppointmentListPage(),
      // Prescriptionpage(),
    ]);
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return "Appointment List";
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
            label: "Appointment List",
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