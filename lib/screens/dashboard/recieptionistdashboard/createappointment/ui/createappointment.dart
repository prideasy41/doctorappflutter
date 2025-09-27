import 'dart:convert';

import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:eazydoctor/models/Appointment/Model_appointmentpage.dart';
import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/p_list/model/p_list_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../../../appquanty/Hints.dart';
import '../../../../../appquanty/constSize.dart';
import '../../../../../client/dio_client.dart';
import '../../../../../const/api.dart';
import '../../../../home/ui/home.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../model/createappointmentmodel.dart';
import 'package:collection/collection.dart';

class Appointmentpage extends StatefulWidget {
  final Resp_plist patientlist;

  const Appointmentpage({Key? key, required this.patientlist});

  @override
  State<Appointmentpage> createState() => _AppointmentpageState();
}

class _AppointmentpageState extends State<Appointmentpage> {
  int? selectedConsultingfees; // selected doctor consulting fees

  String? selectedValue;
  String? selectedMode;
  DateTime? selectedDate;

  String? selectedDoctorId; // selected doctor

  List<Res_Doctor> doctors = []; // API doctor list
  bool isLoadingDoctors = true;

  String? selectedSlotName;

  String? selectedslotId; // selected doctor
  List<Res_Slot> slot_data = []; // API doctor list
  bool isLoadingSlot = true;

  String? selectedpatientId; // selected doctor
  List<Res_Patient> patients_data = []; // API doctor list
  bool isLoadingPatient = true;

  final _formKey = GlobalKey<FormState>();

  Map<String, dynamic>? _formPreview;

  Future<void> pickDate() async {
    final appointDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (appointDate != null) {
      setState(() {
        selectedDate = appointDate;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadDoctors();
    _loadSlot();
  }

  Future<void> _loadSlot() async {
    try {
      final result_slot = await F_getslotapi();
      setState(() {
        slot_data = result_slot;
        isLoadingSlot = false;
      });
    } catch (e) {
      setState(() {
        isLoadingSlot = false;
      });
    }
  }

  Future<void> _loadDoctors() async {
    try {
      final result = await F_getuserapi(); // your API call
      setState(() {
        doctors = result;
        isLoadingDoctors = false;
      });
    } catch (e) {
      setState(() {
        isLoadingDoctors = false;
      });
      debugPrint("Error loading doctors: $e");
    }
  }

  // Future<void> _loadPatients() async {
  //   print("➡️ _loadSlot called"); // Debug
  //
  //   try {
  //     final result_patient = await F_fetchPatients();
  //     setState(() {
  //       patients_data = result_patient;
  //       isLoadingSlot = false;
  //     });
  //   } catch (e) {
  //     setState(() {
  //       isLoadingSlot = false;
  //     });
  //   }
  // }

  Future<List<Res_Doctor>> F_getuserapi() async {
    try {
      final response = await dio.post(
        doctor_list,
        data: {
          'Userid': 2,
        },
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          return (response.data as List)
              .map((e) => Res_Doctor.fromJson(e))
              .toList();
        } else {
          throw Exception("Response is not a list");
        }
      } else {
        throw Exception("Status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching users: $e");
    }
  }

  Future<List<Res_Slot>> F_getslotapi() async {
    try {
      final response = await dio.post(
        slot,
        data: {
          'Userid': 2,
        },
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          return (response.data as List)
              .map((e) => Res_Slot.fromJson(e))
              .toList();
        } else {
          throw Exception("Response is not a list");
        }
      } else {
        throw Exception("Status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching users: $e");
    }
  }

  // Future<List<Res_Patient>> F_fetchPatients() async {
  //   try {
  //     final response = await dio.post(
  //       Kpatient_list,
  //       data: {
  //         'Userid': 2,
  //       },
  //     );
  //
  //     print(response.data);
  //
  //     if (response.statusCode == 200) {
  //       if (response.data is List) {
  //         return (response.data as List)
  //             .map((e) => Res_Patient.fromJson(e))
  //             .toList();
  //       } else {
  //         throw Exception("Response is not a list");
  //       }
  //     } else {
  //       throw Exception("Status code: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception("Error fetching users: $e");
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(
        title: Text(
          "Create Appointments",
          style: TextStyle(
              fontSize: Kh4, fontFamily: 'Jost', fontWeight: FontWeight.bold),
        ),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        key: _formKey, // form key
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   'Registration',
            //   style: TextStyle(color: Colors.black),
            // ),
            // const SizedBox(height: 30),
            // PE_Username(),

            const SizedBox(height: 30),
            Text(
              "👤 Patient: ${widget.patientlist.Patientname}",
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text(
              'Select Doctor:', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            PE_doctor(),
            const SizedBox(height: 30),
            Text(
              'Appointment date', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            AppointmentDate(),

            PE_slot(),

            const SizedBox(height: 30),
            Text(
              'Appointment mode', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.start,
            //   children: [
            //     TextButton(
            //       style: TextButton.styleFrom(
            //         backgroundColor:
            //         selectedMode == MODE_CALL ? KdoctorHeaderBlue : Colors.grey[400],
            //         foregroundColor:
            //         selectedMode == MODE_CALL ? Kdark : Kblack,
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(8),
            //         ),
            //       ),
            //       onPressed: () {
            //         onSelected(MODE_CALL);
            //       },
            //       child: const Text("Call"),
            //     ),
            //     const SizedBox(width: 10), // spacing between buttons
            //     TextButton(
            //       style: TextButton.styleFrom(
            //         backgroundColor:
            //         selectedMode == MODE_WALKIN ? KdoctorHeaderBlue : Colors.grey[400],
            //         foregroundColor:
            //         selectedMode == MODE_WALKIN ? Kdark : Kblack,
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(8),
            //         ),
            //       ),
            //       onPressed: () {
            //         onSelected(MODE_WALKIN);
            //       },
            //       child: const Text("Walk-in"),
            //     ),
            //   ],
            // ),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAppointmentButton("Call"),
                const SizedBox(width: 10),
                _buildAppointmentButton("Walk in"),
              ],
            ),

            const SizedBox(height: 30),
            PE_Weight(),

            const SizedBox(height: 30),
            PE_Bloodpressure(),
            const SizedBox(height: 30),
            PE_Bloodpressure(),
            const SizedBox(height: 30),
            PE_btn_submit(label: 'Submit')
          ],
        ),
      ),
    );
  }

  onSelected(mode) {}

  Widget AppointmentDate() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
      child: CustomDateField(selectedDate: selectedDate, onTap: pickDate),
    );
  }

  Widget PE_Weight() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter weight',
      ),
    ));
  }

  Widget PE_Bloodpressure() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter bloodpressure',
      ),
    ));
  }

  onPressed() {}

  Widget PE_doctor() {
    if (isLoadingDoctors) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: CircularProgressIndicator(),
      );
    }

    if (doctors.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: Text("No doctors available"),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: DropdownButtonFormField<String>(
          value: selectedDoctorId,
          hint: const Text("Select Doctor"),
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: "Doctor",
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          ),
          items: doctors.map((doctor) {
            return DropdownMenuItem<String>(
              value: doctor.userid.toString(),
              child: Text(doctor.fullname),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              selectedDoctorId = newValue;

              final Res_Doctor? selectedDoctor = doctors
                  .firstWhereOrNull((doc) => doc.userid.toString() == newValue);

              if (selectedDoctor != null) {
                // convert consulting fees (string) → double → int
                selectedConsultingfees = selectedDoctor.consultingfees.toInt();
              }
            });
          }),
    );
  }

  Widget PE_slot() {
    if (isLoadingSlot) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: CircularProgressIndicator(),
      );
    }

    if (slot_data.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: Text("No slots available"),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: DropdownButtonFormField<String>(
        value: selectedslotId,
        hint: const Text("Select Slot"),
        isExpanded: true,
        decoration: InputDecoration(
          labelText: "Slot",
          border: const OutlineInputBorder(),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        ),
        items: slot_data.map((slot) {
          return DropdownMenuItem<String>(
            value: slot.timeId.toString(), // keep ID for reference
            child: Text(slot.displayValue), // show name
          );
        }).toList(),
        onChanged: (newValue) {
          setState(() {
            selectedslotId = newValue;
            // find the slot object by ID
            final slot = slot_data
                .firstWhereOrNull((s) => s.timeId.toString() == newValue);
            selectedSlotName = slot?.displayValue; // store the display name
          });
        },
      ),
    );
  }

  Widget PE_btn_submit(
      {required String label,
      Color backgroundColor = KdoctorHeaderBlue,
      double borderRadius = 5.0}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _submitConvertPackage,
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

  Future<void> _submitConvertPackage() async {
    if (selectedDate == null || selectedslotId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select date and slot")),
      );
      return;
    }

    print(selectedDate);
    // Convert slot string (like "10:30 am") to 24-hour format
    // String slot = selectedslotId!.toLowerCase(); // e.g., "10:30 am"
    // final timeParts = slot.split(RegExp(r'[: ]')); // split into hour, minute, am/pm
    // int hour = int.parse(timeParts[0]);
    // int minute = int.parse(timeParts[1]);
    // String period = timeParts[2];
    //
    // if (period == "pm" && hour != 12) {
    //   hour += 12;
    // } else if (period == "am" && hour == 12) {
    //   hour = 0;
    // }
    //
    // // Combine date + time into DateTime
    // final appointmentStart = DateTime(
    //   selectedDate!.year,
    //   selectedDate!.month,
    //   selectedDate!.day,
    //   hour,
    //   minute,
    // );

    final payload = {
      "Appointmenttype": "PATIENT",
      "mode": selectedMode,
      "Appointment_status": "Booked",
      "Appointmentdate": selectedDate!.toIso8601String(),
      "Doctorid": selectedDoctorId.toInt(),
      "Patientid": widget.patientlist.Patientid,
      "Patient_visitor": "PATIENT",
      // "Appointmentstart": appointmentStart.toIso8601String(),
      // "Appointmentid": 5329,
      "Userid": 2,
      "slot": selectedSlotName,
      "consultingfees": selectedConsultingfees,
    };

    print(payload);

    // if (_formKey.currentState.validate()) {
    try {
      final response = await dio.post(
        appointment_add, // <-- your API endpoint here
        data: payload,
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Package converted successfully!")),
        );
        Navigator.pop(context, true); // send success back
      } else {
        throw Exception("Failed to convert package");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
    // }
  }

  // Future<void> _submitConvertPackage() async {
  //
  //   // final payload={
  //   //   "Appointmentid": 5329,
  //   //   "Packageid": _selectedPackage?.packageId,
  //   //   "Packagename": _selectedPackage?.packageName,
  //   //   "Userid": 2
  //   // };
  //
  //   final appointmentStart = "$selectedDate $selectedslotId";
  //
  //   if (appointmentStart.contains("am") || appointmentStart.contains("pm")) {
  //     appointmentStart = appointmentStart.replaceAll(" am", ":00");
  //     appointmentStart = appointmentStart.replaceAll(" pm", ":00");
  //   }
  //
  //   final payload={
  //     "Appointmenttype": "PATIENT",
  //     "mode": selectedMode,
  //     "Appointment_status": "Booked",
  //     "Appointmentdate": selectedDate?.toIso8601String(),
  //     "Doctorid": selectedDoctorId,
  //     // "Appointmentstart": Appointmentstart,
  //     "Appointmentid": 5329,
  //     // "Packageid": _selectedPackage?.packageId,
  //     // "Packagename": _selectedPackage?.packageName,
  //     "Userid": 2,
  //     // Appointmentstart: Appointmentstart,
  //     // Appointmentend: Appointmentstart,
  //     // Patient_visitor: appointment_type,
  //     // // Visitorid: -99,
  //     // // Patientid: selectedPatient.Patientid
  //     // Visitorid: selectedVisitor ? selectedVisitor?.Visitorid : -99,
  //     // Patientid: selectedPatient ? selectedPatient?.Patientid : -99,
  //     // Weight: Number(weight),
  //     // Bp: bp,
  //     slot: selectedValue,
  //     "slot": selectedValue,
  //     "consultingfees": selectedConsultingfees
  //   };
  //
  //   print(payload);
  //
  //   if (_formKey.currentState!.validate()) {
  //     try {
  //       final response = await dio.post(
  //           iu_package, // <-- your API endpoint here
  //           data: payload
  //       );
  //
  //       if (response.statusCode == 200) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(content: Text("Package converted successfully!")),
  //         );
  //         Navigator.pop(context, true); // send success back
  //       } else {
  //         throw Exception("Failed to convert package");
  //       }
  //     } catch (e) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Error: $e")),
  //       );
  //     }
  //   }
  // }

  // Widget PE_btn_submit( { required String label,
  //   Color backgroundColor=KdoctorHeaderBlue,
  //   double borderRadius=5.0}) {
  //
  //   return Container(
  //     margin: const EdgeInsets.symmetric(horizontal: 20),
  //     width: double.infinity,
  //
  //     child: ElevatedButton(
  //       onPressed: onPressed,
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: backgroundColor,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(borderRadius),
  //         ),
  //       ),
  //       child: Text(
  //         label,
  //         style: const TextStyle(color: Kwhite),
  //       ),
  //     ),
  //   );
  // }

  // Widget PE_patientlist(){
  //   return(
  //       Autocomplete<String>(
  //           optionsBuilder: (TextEditingValue textEditingValue) async {
  //             await F_fetchPatients(textEditingValue.text);
  //             return _suggestions;
  //           },
  //           fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
  //             _controller.text = controller.text;
  //             return TextField(
  //               controller: controller,
  //               focusNode: focusNode,
  //               decoration: InputDecoration(
  //                 labelText: "Search",
  //                 border: const OutlineInputBorder(),
  //                 suffixIcon: _isLoading
  //                     ? const Padding(
  //                   padding: EdgeInsets.all(8.0),
  //                   child: CircularProgressIndicator(strokeWidth: 2),
  //                 )
  //                     : const Icon(Icons.search),
  //               ),
  //             );
  //           },
  //           onSelected: (String selection) {
  //             debugPrint("✅ You selected: $selection");
  //           },
  //           optionsViewBuilder: (context, onSelected, options) {
  //             return Align(
  //               alignment: Alignment.topLeft,
  //               child: Material(
  //                 elevation: 4.0,
  //                 child: SizedBox(
  //                   height: 200,
  //                   child: ListView.builder(
  //                     itemCount: options.length,
  //                     itemBuilder: (context, index) {
  //                       final option = options.elementAt(index);
  //                       return ListTile(
  //                         title: Text(option),
  //                         onTap: () => onSelected(option),
  //                       );
  //                     },
  //                   ),
  //                 ),
  //               ),
  //             );
  //           }
  //       )
  //   );
  // }

  Widget _buildAppointmentButton(String mode) {
    final bool isSelected = selectedMode == mode;

    return SizedBox(
      width: 110, // ✅ fixed width for all buttons (adjust as needed)
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: isSelected ? KdoctorHeaderBlue : Colors.grey[400],
          foregroundColor: isSelected ? Kdark : Kblack,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          setState(() {
            selectedMode = mode; // ✅ update selected mode
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(mode),
            const SizedBox(width: 5),
            // ✅ Reserve space for tick so size won't change
            Icon(
              Icons.check,
              size: 18,
              color: isSelected ? Kdark : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
