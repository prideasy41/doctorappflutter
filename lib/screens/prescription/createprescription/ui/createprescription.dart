import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import '../../../../appquanty/Hints.dart';
import '../../../../appquanty/constSize.dart';
import '../../../../client/dio_client.dart';
import '../../../../const/api.dart';
// import '../../../dashboard/doctordashboard/listappointment/model/Appointment_response.dart';
import '../../../package/model/package_resp.dart';
import '../../prescriptionstore.dart';
import '../model/createprescription_model.dart';
import '../../../dashboard/recieptionistdashboard/listappointment/model/appointmentlist_resp.dart';


class Prescriptionpage extends StatefulWidget {
  // const Prescriptionpage({super.key});

  final IRes_sectionlist_recieptionistappointment appointment;

   const Prescriptionpage({Key? key, required this.appointment}) : super(key: key);
  @override
  State<Prescriptionpage> createState() => _PrescriptionpageState();
}

class _PrescriptionpageState extends State<Prescriptionpage> {

  Resp_searchdescription? selectedItem;
  List<Resp_searchdescription> prescription = [];

  String? selectedValue;
  List<SectionAppointmentList> patients = []; // API data here
  bool isLoadingPatients = true;

  // String? selectedValue;

  bool isLoading = false;
  Timer? _debounce;

  Future<List<Resp_searchdescription>> F_getuserapi(String input, String searchField) async {
    try {
      final response = await dio.post(
        search_description,
        data: {
          'Userid': 1,
          'Search': input,
          'Searchfield': searchField,  // ✅ dynamic
        },
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          return (response.data as List)
              .map((e) => Resp_searchdescription.fromJson(e))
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

  void _searchPatients(String input, String searchField) async {
    if (input.isEmpty) {
      setState(() => prescription = []);
      return;
    }

    setState(() => isLoading = true);

    try {
      final result = await F_getuserapi(input, searchField);  // ✅ pass CO/HO
      setState(() {
        prescription = result;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("API error: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadPatients();
  }

  Future<void> _loadPatients() async {
    try {
      final result = await fetchAppointments(); // call your API
      setState(() {
        patients = result;
        isLoadingPatients = false;
      });
    } catch (e) {
      debugPrint("Error fetching patients: $e");
      setState(() => isLoadingPatients = false);
    }
  }

  Future<List<SectionAppointmentList>> fetchAppointments() async {
    final response = await dio.post(
      appointment_list,
      data: {"Userid": 1, "DWM": "DAY"},
    );

    if (response.statusCode == 200) {
      final data = response.data as List;
      return data.map((e) => SectionAppointmentList.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load appointments");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(title: Text("Create Prescription",
        style: TextStyle(fontSize: Kh4, fontFamily: 'Jost',
            fontWeight: FontWeight.bold),),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   'Select Patient:', // This is your label
            //   style: TextStyle(
            //     fontSize: 16,
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            // PE_patient(),
            // if (selectedValue != null)
            //   Text(
            //     "Confirmed patient ID: $selectedValue",
            //     style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            //   ),

            const SizedBox(height: 30),
            Text("👤 Patientsss: ${widget.appointment}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            const SizedBox(height: 30),
            Autocomplete<Resp_searchdescription>(
              optionsBuilder: (TextEditingValue tev) {
                if (tev.text.isEmpty) return const Iterable<Resp_searchdescription>.empty();
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(milliseconds: 100), () {
                  _searchPatients(tev.text.trim(), 'CO');
                });
                return prescription; // API already returns filtered options
              },
              displayStringForOption: (o) => o.Description,
              // Keep this to store the REAL chosen object (works for mouse click AND Enter)
              onSelected: (Resp_searchdescription selection) {
                selectedItem = selection; // no print here
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Enter CO',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (value) {
                    final match = prescription.firstWhere(
                          (item) => item.Description.toLowerCase() == value.toLowerCase(),
                      orElse: () => Resp_searchdescription(Id: 0, Description: value),
                    );

                    setState(() {
                      selectedItem = match;
                      PrescriptionStore.coList.add(match);  // ✅ save globally
                    });

                    debugPrint("Saved in CO: ${match.Description} (ID: ${match.Id})");
                    // Only print when Enter is pressed
                    // Prefer the object captured by onSelected (correct Id/Description)
                    // final text = value.trim();
                    //
                    // // If user pressed Enter without picking from the list,
                    // // try to find an EXACT match (case-insensitive, trimmed)
                    // Resp_searchdescription? toShow = selectedItem;
                    // print("hhhh ${selectedItem}");
                    // final match = prescription.firstWhere(
                    //       (item) => item.Description.trim().toLowerCase() == text.toLowerCase(),
                    //   orElse: () => Resp_searchdescription(Id: 0, Description: value),
                    // );
                    //
                    // if (toShow != null) {
                    //   setState(() {
                    //     selectedItem = toShow;
                    //   });
                    //   debugPrint("Enter pressed: ${toShow.Description} (ID: ${toShow.Id})");
                    // } else {
                    //   // no exact match — don't fabricate an Id
                    //   debugPrint("Enter pressed: no exact match for \"$text\"");
                    // }
                  },
                );
              },
            ),

            const SizedBox(height: 20),

            if (selectedItem != null)
              Text(
                "You selected: ${selectedItem!.Description} (ID: ${selectedItem!.Id})",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

            const SizedBox(height: 30),
            Autocomplete<Resp_searchdescription>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<Resp_searchdescription>.empty();
                }
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(milliseconds: 300), () {
                  _searchPatients(textEditingValue.text, "HO");  // ✅ HO
                });
                return prescription;
              },
              displayStringForOption: (Resp_searchdescription option) => option.Description,
              onSelected: (Resp_searchdescription selection) {
                setState(() {
                  selectedItem = selection;
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Enter HO',
                    border: const OutlineInputBorder(),
                    suffixIcon: null,
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
            Autocomplete<Resp_searchdescription>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<Resp_searchdescription>.empty();
                }
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(milliseconds: 300), () {
                  _searchPatients(textEditingValue.text, "EX");  // ✅ HO
                });
                return prescription;
              },
              displayStringForOption: (Resp_searchdescription option) => option.Description,
              onSelected: (Resp_searchdescription selection) {
                setState(() {
                  selectedItem = selection;
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Enter examination',
                    border: const OutlineInputBorder(),
                    suffixIcon: null,
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
            Autocomplete<Resp_searchdescription>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<Resp_searchdescription>.empty();
                }
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(milliseconds: 300), () {
                  _searchPatients(textEditingValue.text, "TRT");  // ✅ HO
                });
                return prescription;
              },
              displayStringForOption: (Resp_searchdescription option) => option.Description,
              onSelected: (Resp_searchdescription selection) {
                setState(() {
                  selectedItem = selection;
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Enter Treatment',
                    border: const OutlineInputBorder(),
                    suffixIcon: null,
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
            Autocomplete<Resp_searchdescription>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<Resp_searchdescription>.empty();
                }
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(milliseconds: 300), () {
                  _searchPatients(textEditingValue.text, "EXC");  // ✅ HO
                });
                return prescription;
              },
              displayStringForOption: (Resp_searchdescription option) => option.Description,
              onSelected: (Resp_searchdescription selection) {
                setState(() {
                  selectedItem = selection;
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Enter exercise',
                    border: const OutlineInputBorder(),
                    suffixIcon: null,
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
            PE_btn_submit(label: 'Submit'),
          ],
        ),
      ),
    );
  }

  // Widget PE_patient(){
  //   return(
  //       DropdownButton<String>(
  //         value: selectedValue,
  //
  //         items: <String>['Option 1', 'Option 2', 'Option 3']
  //             .map<DropdownMenuItem<String>>((String value) {
  //           return DropdownMenuItem<String>(
  //             value: value,
  //             child: Text(value),
  //           );
  //         }).toList(),
  //         onChanged: (String? newValue) {
  //           setState(() {
  //             selectedValue = newValue!;
  //           });
  //         },
  //       ));
  // }

  Widget PE_patient() {
    if (isLoadingPatients) {
      return const Center(child: CircularProgressIndicator());
    }
    if (patients.isEmpty) {
      return const Text("No patients found");
    }

    // Flatten patients across all date sections
    final allPatients = patients.expand((section) => section.datalist).toList();

    return RawKeyboardListener(
      focusNode: FocusNode(), // important: listener needs a focus node
      autofocus: true,        // automatically focus so key events are captured
      onKey: (RawKeyEvent event) {
        if (event is RawKeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.enter ||
                event.logicalKey == LogicalKeyboardKey.numpadEnter)) {
          if (selectedValue != null) {
            print("Enter pressed! Selected patient ID: $selectedValue");
            // 👉 Call your function here
          }
        }
      },
      child: DropdownButton<String>(
        hint: const Text("Select Patient"),
        value: selectedValue,
        isExpanded: true,
        items: allPatients.map((patient) {
          return DropdownMenuItem<String>(
            value: patient.appointmentId.toString(),
            child: Text(patient.patientName),
          );
        }).toList(),
        onChanged: (String? newValue) {
          setState(() {
            selectedValue = newValue;
          });
          debugPrint("Selected patient ID: $newValue");
        },
      ),
    );
  }

  Widget PE_CO(){
    return(
        DropdownButton<String>(
          value: selectedValue,

          items: <String>['Option 1', 'Option 2', 'Option 3']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedValue = newValue!;
            });
          },
        ));
  }

  Widget PE_HO(){
    return(
        DropdownButton<String>(
          value: selectedValue,

          items: <String>['Option 1', 'Option 2', 'Option 3']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedValue = newValue!;
            });
          },
        ));
  }

  Widget PE_examination(){
    return(
        DropdownButton<String>(
          value: selectedValue,

          items: <String>['Option 1', 'Option 2', 'Option 3']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedValue = newValue!;
            });
          },
        ));
  }


  onPressed(){

  }

  Widget PE_btn_submit( { required String label,
    Color backgroundColor=KdoctorHeaderBlue,
    double borderRadius=5.0}) {

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,

      child: ElevatedButton(
        onPressed: onPressed,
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
}

