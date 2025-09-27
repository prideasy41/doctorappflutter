import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/prescriptionlist/bloc/prescriptionlist_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:grouped_list/grouped_list.dart';
import 'package:eazydoctor/appquanty/constSize.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';

import '../../../../dashboard/doctordashboard/createprescription/ui/createprescription.dart';
import '../../../recieptionistdashboard/reciept/ui/reciept.dart';
import '../bloc/prescriptionlist_bloc.dart';
import '../bloc/prescriptionlist_state.dart';
import '../model/prescriptionlist_model.dart';

class PrescriptionlistPage extends StatefulWidget {
  const PrescriptionlistPage({super.key});
  @override
  State<PrescriptionlistPage> createState() => _PrescriptionlistPageState();
}

class _PrescriptionlistPageState extends State<PrescriptionlistPage> {

  Person? _selectedAppointment; // Track selected patient

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PrescriptionlistBloc>().add(LoadPrescriptionlist());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _bookedAppointmentList(),

      // 🔹 Small Floating Button
      floatingActionButton: FloatingActionButton.small(
        onPressed: () {
          if (_selectedAppointment != null) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) =>
            //         Prescriptionpage(appointment: _selectedAppointment!),
            //   ),
            // );

            // Navigator.push(context, MaterialPageRoute(builder: (context)=>
            //     Recieptpage(patientlist: _selectedAppointment!)));

          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Please select a patient first")),
            );
          }
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.navigate_next),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _bookedAppointmentList() {
    return BlocBuilder<PrescriptionlistBloc, PrescriptionlistState>(
      builder: (context, state) {
        if (state is PrescriptionlistInitial) {
          return const Center(child: Text("Loading List"));
        } else if (state is PrescriptionlistLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is PrescriptionlistLoaded) {
          // 👇 Cast to Person list
          List<Person> appointmentlist = List<Person>.from(state.appointmentlist);

          return RefreshIndicator(
            onRefresh: () async {
              context.read<PrescriptionlistBloc>().add(LoadPrescriptionlist());
              await Future.delayed(const Duration(seconds: 1));
            },
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: appointmentlist.length,
              itemBuilder: (context, index) {
                final user = appointmentlist[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Example: Using ListTile for debugging
                    // ListTile(
                    //   title: Text(user.name),
                    //   subtitle: Text("Age: ${user.age}"),
                    // ),

                    // 👇 Bind Person object to your custom card
                    BookedAppointCard(user),

                    const Divider(),
                  ],
                );
              },
            ),
          );
        } else if (state is PrescriptionlistLoadFailure) {
          return Center(child: Text("Error: ${state.message}"));
        }
        return const SizedBox();
      },
    );
  }


  // Widget BookedAppointCard(Resp_appointmentlist appt) {
  //   final isSelected = _selectedAppointment == appt;
  //
  //   return InkWell(
  //     onTap: () {
  //       setState(() {
  //         _selectedAppointment = appt; // Save selected card
  //       });
  //     },
  //     child: Card(
  //       color: isSelected ? Colors.blue[50] : Kwhite, // Highlight selected
  //       elevation: 2,
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //       margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //       child: Padding(
  //         padding: const EdgeInsets.all(12),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               appt.Patientname,
  //               style: const TextStyle(
  //                 fontWeight: FontWeight.bold,
  //                 fontSize: KfontLg,
  //               ),
  //             ),
  //             const SizedBox(height: 6),
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //               children: [
  //                 Text("Time: ${appt.Appointmentstart} - ${appt.Appointmentend}",
  //                     style: const TextStyle(fontSize: 15)),
  //               ],
  //             ),
  //             const SizedBox(height: 6),
  //             Text("Doctor: ${appt.Doctorname}",
  //                 style: const TextStyle(fontSize: 15)),
  //             const SizedBox(height: 6),
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //               children: [
  //                 Text("BP: ${appt.Bp}", style: const TextStyle(fontSize: 15)),
  //                 Text("Weight: ${appt.Weight}",
  //                     style: const TextStyle(fontSize: 15)),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget BookedAppointCard(Person appt) {
    final isSelected = _selectedAppointment == appt;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedAppointment = appt; // Save selected card
        });

        // Navigate after updating state
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(
        //     builder: (_) => Recieptpage(patientlist: _selectedAppointment!),
        //   ),
        // );


      },
      child: Card(
        color: Kwhite, // keep same background always
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isSelected
              ? const BorderSide(color: Colors.blue, width: 2) // highlight border
              : BorderSide.none, // no border when not selected
        ),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appt.name,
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
                    "Amount: ${appt.age}",
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }
}


