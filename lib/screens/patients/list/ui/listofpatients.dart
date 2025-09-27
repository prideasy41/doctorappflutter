import 'package:eazydoctor/screens/patients/list/model/patientlist_resp.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/patientlist_bloc.dart';
import '../bloc/patientlist_event.dart';
import '../bloc/patientlist_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../service/patientlist_service.dart';

class Patientlist extends StatefulWidget {
  const Patientlist({super.key});
  @override
  State<Patientlist> createState() => _PatientlistState();
}

class _PatientlistState extends State<Patientlist> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PatientlistBloc>().add(LoadPatientlist());
    });
  }

  @override
  Widget build(BuildContext context) {
    return _userList();
  }

  Widget _userList() {
    return BlocBuilder<PatientlistBloc, PatientlistState>(
      builder: (context, state) {
        if (state is PatientlistInitial) {
          return const Center(child: Text("Press button to load users"));
        } else if (state is PatientlistLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is PatientlistLoaded) {
          List<Resp_patientlist> filteredList = List.from(state.patientlist);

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
                            return patient.Patientname.toLowerCase().contains(query) ||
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
                        context.read<PatientlistBloc>().add(LoadPatientlist());
                        /// Wait until BLoC finishes reload (simple delay so loader can show)
                        await Future.delayed(const Duration(seconds: 1));
                      },
                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(), // important!
                        itemCount: filteredList.length,
                        itemBuilder: (_, index) {
                          final user = filteredList[index];
                          return ListTile(
                            title: Text(user.Patientname),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Contact: ${user.Contactno}"),
                                Text("Age: ${user.Age}"),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        } else if (state is PatientlistLoadFailure) {
          return Center(child: Text("Error: ${state.message}"));
        }
        return const SizedBox();
      },
    );
  }
}
