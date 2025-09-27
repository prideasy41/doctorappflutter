import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/p_list/model/p_list_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

import '../../../../../appquanty/constSize.dart';
import '../../../../../appquanty/constantcolor.dart';
import '../../../recieptionistdashboard/createappointment/ui/createappointment.dart';
import '../../../recieptionistdashboard/reciept/ui/reciept.dart';
import '../../createpatient/ui/createpatient.dart';
import '../bloc/p_list_bloc.dart';
import '../bloc/p_list_event.dart';
import '../bloc/p_list_state.dart';

class Plist extends StatefulWidget {
  const Plist({super.key});

  @override
  State<Plist> createState() => _PlistState();
}

class _PlistState extends State<Plist> {
  Resp_plist? _selectedAppointment; // Track selected patient

  String userType = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlistBloc>().add(LoadPlist());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _userList(),
      floatingActionButton: SpeedDial(
        icon: Icons.add, // main icon
        activeIcon: Icons.close,
        backgroundColor: Colors.blue,
        children: [
          SpeedDialChild(
            child: const Icon(Icons.person_add),
            label: 'Add Patient',
            onTap: () async {
              if (_selectedAppointment != null) {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PatientAddPage(),
                  ),
                );

                if (result == true) {
                  // 👈 reload patient list when returning
                  context.read<PlistBloc>().add(LoadPlist());
                }
                // Navigator.of(context).pushReplacement(
                //   MaterialPageRoute(builder: (_) => const PatientAddPage()),
                // );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const PatientAddPage(),
                //   ),
                // );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) =>
                //           Patientaddpage()
                //   ),
                // );
                // Navigate to prescription page
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) =>
                //             Packagepage(patientlist: _selectedAppointment!)));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Please select a patient first")),
                );
              }
            },
          ),
          SpeedDialChild(
            child: const Icon(Icons.refresh),
            label: 'Payment',
            onTap: () {
              // context.read<PlistBloc>().add(LoadPlist());
              if (_selectedAppointment != null) {
                // Navigate to prescription page
                // Navigator.push(context, MaterialPageRoute(builder: (context)=>Recieptpage()));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Recieptpage(patientlist_list: _selectedAppointment),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Please select a patient first")),
                );
              }
            },
          ),
          SpeedDialChild(
            child: const Icon(Icons.download),
            label: "Create Appoint",
            onTap: () {
              // TODO: Handle export logic
              if (_selectedAppointment != null) {
                // Navigate to prescription page
                // Navigator.push(context, MaterialPageRoute(builder: (context)=>Appointmentpage()));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Appointmentpage(patientlist: _selectedAppointment!),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Please select a patient first")),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _userList() {
    return BlocBuilder<PlistBloc, PlistState>(
      builder: (context, state) {
        if (state is PlistInitial) {
          return const Center(child: Text("Press button to load users"));
        } else if (state is PlistLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is PlistLoaded) {
          List<Resp_plist> filteredList = List.from(state.patientlist);

          return StatefulBuilder(
            builder: (context, setState) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      decoration: const InputDecoration(
                        labelText: "Search Patient / Contact No.",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        setState(() {
                          final query = value.toLowerCase();
                          filteredList = state.patientlist.where((patient) {
                            return patient.Patientname.toLowerCase()
                                    .contains(query) ||
                                patient.Contactno.toLowerCase().contains(query);
                          }).toList();
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        /// Call your BLoC event to reload patient list
                        context.read<PlistBloc>().add(LoadPlist());

                        /// Wait until BLoC finishes reload (simple delay so loader can show)
                        await Future.delayed(const Duration(seconds: 1));
                      },
                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: filteredList.length,
                        itemBuilder: (_, index) {
                          final user = filteredList[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Patient Header
                              // ListTile(
                              //   title: Text(user.Patientname),
                              //   subtitle: Text("Contact: ${user.Contactno}"),
                              // ),

                              // Bind this patient to your card
                              BookedAppointCard(user),

                              const Divider(),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        } else if (state is PlistLoadFailure) {
          return Center(child: Text("Error: ${state.message}"));
        }
        return const SizedBox();
      },
    );
  }

  Widget BookedAppointCard(Resp_plist appt) {
    final isSelected = _selectedAppointment == appt;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedAppointment = appt; // Save selected card
        });
      },
      child: Card(
        color: Kwhite,
        // keep same background always
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isSelected
              ? const BorderSide(
                  color: Colors.blue, width: 2) // highlight border
              : BorderSide.none, // no border when not selected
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
                    "Contactno: ${appt.Contactno}",
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                "Emailid: ${appt.Emailid}",
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Age: ${appt.Age}",
                      style: const TextStyle(fontSize: 15)),
                  Text("Gender: ${appt.Gender}",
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
