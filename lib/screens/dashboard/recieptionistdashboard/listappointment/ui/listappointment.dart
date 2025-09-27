import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:grouped_list/grouped_list.dart';
import 'package:eazydoctor/appquanty/constSize.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';

import '../../../../dashboard/doctordashboard/createprescription/ui/createprescription.dart';
// import '../../../../package/ui/package.dart';
import '../../../recieptionistdashboard/package/ui/package.dart';

import '../../../recieptionistdashboard/reciept/ui/reciept.dart';
import '../../createpatient/ui/createpatient.dart';
import '../../p_list/model/p_list_model.dart';
import '../bloc/listAppointment_bloc.dart';
import '../bloc/listAppointment_event.dart';
import '../bloc/listAppointment_state.dart';
import '../model/Appointment_response.dart';
import '../model/appointmentlist_resp.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppointmentListPage extends StatefulWidget {
  const AppointmentListPage({super.key});
  @override
  State<AppointmentListPage> createState() => _AppointmentListPageState();
}

class _AppointmentListPageState extends State<AppointmentListPage> {
  Resp_plist? _selectedAppointment; // Track selected patient

  // 0 = All, 1 = Pending, 2 = Completed
  int _selectedFilterIndex = 0;

  String userType = '';

  @override
  void initState() {
    super.initState();
    loadUserType();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppointmentListBloc>().add(LoadAppointmentlist());
    });
  }

  // @override
  // void initState() {
  //   super.initState();
  //   loadUserType();
  // }

  Future<void> loadUserType() async {
    final prefs = await SharedPreferences.getInstance();
    String type = prefs.getString('userType') ?? '';
    setState(() {
      userType = type;
    });
  }

  final List<Resp_recieption_appointmentlist> dummyAppointments = [
    Resp_recieption_appointmentlist(
      Appointmentid: 1,
      Appointmentstart: "2025-09-23 10:00",
      Appointmentend: "2025-09-23 10:30",
      Appointmenttype: "Consultation",
      Doctorid: 101,
      Doctorname: "Dr. Sharma",
      Mode: "Offline",
      Patientid: 201,
      Visitorid: 0,
      Remarks: "General Checkup",
      Appointment_status: "Confirmed",
      Bp: "120/80",
      Weight: 70,
      Groupid: 1,
      Consultingfees: 500,
      Createdby: 1,
      Createdon: "2025-09-22",
      Modifiedby: 1,
      Modifiedon: "2025-09-22",
      Patientname: "Ramesh Patel",
      Visitorname: "",
      Reasonforcancel: "",
      Patient_visitor: "Patient",
      status: "Pending", // <-- ✅ API dummy status
    ),
    Resp_recieption_appointmentlist(
      Appointmentid: 2,
      Appointmentstart: "2025-09-23 11:00",
      Appointmentend: "2025-09-23 11:30",
      Appointmenttype: "Consultation",
      Doctorid: 102,
      Doctorname: "Dr. Mehta",
      Mode: "Online",
      Patientid: 202,
      Visitorid: 0,
      Remarks: "Follow-up",
      Appointment_status: "Confirmed",
      Bp: "110/70",
      Weight: 65,
      Groupid: 2,
      Consultingfees: 400,
      Createdby: 1,
      Createdon: "2025-09-22",
      Modifiedby: 1,
      Modifiedon: "2025-09-22",
      Patientname: "Sneha Desai",
      Visitorname: "",
      Reasonforcancel: "",
      Patient_visitor: "Patient",
      status: "Completed", // <-- ✅ API dummy status
    ),
  ];

  Future<Map<String, String>> getLoginData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'userType': prefs.getString('userType') ?? '',
    };
  }

  @override
  Widget build(BuildContext context) {
    // If userType is not yet loaded, you can show a loader or skip SpeedDial
    if (userType.isEmpty) {
      return Scaffold(
        body: _bookedAppointmentList(),
      );
    }

    // Build children list based on userType
    List<SpeedDialChild> speedDialChildren = [];

    if (userType == "DOCTOR") {
      // Payment button
      speedDialChildren.add(
        SpeedDialChild(
          child: const Icon(Icons.payment),
          label: "Payment",
          onTap: () {
            if (_selectedAppointment != null) {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => Recieptpage(patientlist: _selectedAppointment!)),
              // );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select a patient first")),
              );
            }
          },
        ),
      );

      // Prescription button
      speedDialChildren.add(
        SpeedDialChild(
          child: const Icon(Icons.note_alt), // Icon for Prescription
          label: "Prescription",
          onTap: () {
            if (_selectedAppointment != null) {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //       builder: (context) =>
              //           Prescriptionpage(appointment: _selectedAppointment!)
              //   ),
              // );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select a patient first")),
              );
            }
          },
        ),
      );
    }

    if (userType == "RECEPTIONIST") {
      speedDialChildren.add(
        SpeedDialChild(
          child: const Icon(Icons.add),
          label: "Packages",
          onTap: () {
            if (_selectedAppointment != null) {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => Packagepage(patientlist: _selectedAppointment)),
              // );
              // Navigate to packages page
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select a patient first")),
              );
            }
          },
        ),
      );
      speedDialChildren.add(
        SpeedDialChild(
          child: const Icon(Icons.note_alt), // Icon for Prescription
          label: "Prescription",
          onTap: () {
            if (_selectedAppointment != null) {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //       builder: (context) =>
              //           Prescriptionpage(appointment: _selectedAppointment!)
              //   ),
              // );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select a patient first")),
              );
            }
          },
        ),
      );
      speedDialChildren.add(
        SpeedDialChild(
          child: const Icon(Icons.note_alt), // Icon for Prescription
          label: "Patient",
          onTap: () {
            if (_selectedAppointment != null) {
              const SnackBar(content: Text(" a patient first"));
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //       builder: (context) =>
              //           Patientaddpage(patientlist: _selectedAppointment!)
              //   ),
              // );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select a patient first")),
              );
            }
          },
        ),
      );
    }

    return Scaffold(
      body: _bookedAppointmentList(),
      floatingActionButton: speedDialChildren.isNotEmpty
          ? SpeedDial(
        animatedIcon: AnimatedIcons.menu_close,
        backgroundColor: Colors.blue,
        children: speedDialChildren,
      )
          : null, // hide FAB if no buttons for this user
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     body: _bookedAppointmentList(),
  //     floatingActionButton: SpeedDial(
  //       animatedIcon: AnimatedIcons.menu_close,
  //       backgroundColor: Colors.blue,
  //       children: [
  //         SpeedDialChild(
  //           child: const Icon(Icons.payment),
  //           label: "Payment",
  //           onTap: () {
  //             if (_selectedAppointment != null) {
  //               Navigator.push(
  //                 context,
  //                 MaterialPageRoute(builder: (context) => Recieptpage()),
  //               );
  //             } else {
  //               ScaffoldMessenger.of(context).showSnackBar(
  //                 const SnackBar(content: Text("Please select a patient first")),
  //               );
  //             }
  //           },
  //         ),
  //         SpeedDialChild(
  //           child: const Icon(Icons.add),
  //           label: "Packages",
  //           onTap: () {
  //             if (_selectedAppointment != null) {
  //               // Navigator.push(
  //               //   context,
  //               //   MaterialPageRoute(builder: (context) => Packagepage()),
  //               // );
  //             } else {
  //               ScaffoldMessenger.of(context).showSnackBar(
  //                 const SnackBar(content: Text("Please select a patient first")),
  //               );
  //             }
  //           },
  //         ),
  //       ],
  //     ),
  //     floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
  //   );
  // }

  Widget _bookedAppointmentList() {
    return BlocBuilder<AppointmentListBloc, AppointmenlistState>(
      builder: (context, state) {
        if (state is AppointmenlistInitial) {
          return const Center(child: Text("Loading List"));
        } else if (state is AppointmenlistLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AppointmenlistLoaded) {
          // Sectioned data
          // List<IRes_sectionlist_recieptionistappointment> sectionedList =
          // List.from(state.appointmentlist);

          List<Resp_recieption_appointmentlist> flatList = List.from(dummyAppointments);

          // Flatten into a single list
          // List<Resp_recieption_appointmentlist> flatList = sectionedList
          //     .expand((s) => s.Datalist)
          //     .cast<Resp_recieption_appointmentlist>()
          //     .toList();

          // Apply filter
          // List<Resp_recieption_appointmentlist> filteredList =
          // _applyFilter(flatList, _selectedFilterIndex);
          //
          // // Clear selection if not visible
          // if (_selectedAppointment != null &&
          //     !filteredList.contains(_selectedAppointment)) {
          //   WidgetsBinding.instance.addPostFrameCallback((_) {
          //     if (mounted) {
          //       setState(() {
          //         _selectedAppointment = null;
          //       });
          //     }
          //   });
          // }

          List<Resp_recieption_appointmentlist> filteredList =
          _applyFilter(flatList, _selectedFilterIndex);

          // Clear selection if not visible
          if (_selectedAppointment != null &&
              !filteredList.contains(_selectedAppointment)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _selectedAppointment = null;
                });
              }
            });
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<AppointmentListBloc>().add(LoadAppointmentlist());
              await Future.delayed(const Duration(seconds: 1));
            },
            child: Column(
              children: [
                // Toggle buttons
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: ToggleButtons(
                          isSelected: [
                            _selectedFilterIndex == 0,
                            _selectedFilterIndex == 1,
                            _selectedFilterIndex == 2,
                          ],
                          onPressed: (index) {
                            setState(() {
                              _selectedFilterIndex = index;
                            });
                          },
                          borderRadius: BorderRadius.circular(8),
                          selectedBorderColor: Colors.blue,
                          fillColor: Colors.blue.withOpacity(0.08),
                          children: const [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              child: Text('All'),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              child: Text('Pending'),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              child: Text('Completed'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('${filteredList.length}'),
                      ),
                    ],
                  ),
                ),

                // The list view
                Expanded(
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final appt = filteredList[index];
                      return BookedAppointCard(appt);
                    },
                  ),
                ),
              ],
            ),
          );
        } else if (state is AppointmenlistLoadFailure) {
          return Center(child: Text("Error: ${state.message}"));
        }
        return const SizedBox();
      },
    );
  }

  /// Normalize status string
  // String _statusOf(Resp_recieption_appointmentlist appt) {
  //   //   final status = (appt as dynamic).Status?.toString().toLowerCase() ??
  //   //       (appt as dynamic).status?.toString().toLowerCase() ??
  //   //       (appt as dynamic).Appointmentstatus?.toString().toLowerCase() ??
  //   //       "";
  //   //
  //   //   if (status == "completed") return "completed";
  //   //   if (status == "pending") return "pending";
  //   //
  //   //   return "pending"; // fallback
  //   // }

  String _statusOf(Resp_recieption_appointmentlist appt) {
    final status = appt.status.toLowerCase() ?? ""; // <-- direct access

    if (status == "completed") return "completed";
    if (status == "pending") return "pending";

    return "pending"; // default
  }

  /// Apply filter
  List<Resp_recieption_appointmentlist> _applyFilter(
      List<Resp_recieption_appointmentlist> list, int filterIndex) {
    if (filterIndex == 0) return list; // All

    if (filterIndex == 1) {
      // Pending
      return list.where((a) => _statusOf(a) == "pending").toList();
    } else {
      // Completed
      return list.where((a) => _statusOf(a) == "completed").toList();
    }
  }

  /// Card widget
  Widget BookedAppointCard(Resp_recieption_appointmentlist appt) {
    final isSelected = _selectedAppointment == appt;

    return InkWell(
      // onTap: () {
      //   setState(() {
      //     _selectedAppointment = appt;
      //   });
      // },
      child: Card(
        color: Kwhite,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isSelected
              ? const BorderSide(color: Colors.blue, width: 2)
              : BorderSide.none,
        ),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appt.Patientname,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: KfontLg,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Time: ${appt.Appointmentstart} - ${appt.Appointmentend}",
                    style: const TextStyle(fontSize: 15),
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _statusOf(appt) == "completed"
                          ? Colors.green.withOpacity(0.15)
                          : Colors.orange.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _statusOf(appt).toUpperCase(),
                      style: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                "Doctor: ${appt.Doctorname}",
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("BP: ${appt.Bp}", style: const TextStyle(fontSize: 15)),
                  Text("Weight: ${appt.Weight}",
                      style: const TextStyle(fontSize: 15)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


