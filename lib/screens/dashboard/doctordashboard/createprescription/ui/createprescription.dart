import 'dart:async';

import 'package:eazydoctor/models/Prescription/Model_prescription.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import '../../../../../appquanty/Hints.dart';
import '../../../../../appquanty/constSize.dart';
import '../../../../../client/dio_client.dart';
import '../../../../../const/api.dart';
import '../../../../package/model/package_resp.dart';
import '../../../recieptionistdashboard/listappointment/model/Appointment_response.dart';
import '../../../recieptionistdashboard/listappointment/ui/listappointment.dart';
import '../../../recieptionistdashboard/listappointment/model/appointmentlist_resp.dart';

import '../model/createprescription_model.dart';

class Prescriptionpage extends StatefulWidget {

  final Resp_recieption_appointmentlist appointment;
  const Prescriptionpage({Key? key, required this.appointment});
  @override
  State<Prescriptionpage> createState() => _PrescriptionpageState();
}

class _PrescriptionpageState extends State<Prescriptionpage> with SingleTickerProviderStateMixin {
  Resp_searchdescription? selectedItem;
  List<Resp_searchdescription> prescription = [];
  Timer? _debounce;

  bool isLoading = false;

  final Map<String, String> selectItems = {
    "CO": "CO",
    "HO": "HO",
    "Investigation": "Investigation",
    "EXAM": "Examination",
    "TRT": "Treatment",
    "EXC": "Exercise",
  };

  // 🔹 Category-wise lists
  List<Resp_searchdescription> coList = [];
  List<Resp_searchdescription> hoList = [];
  List<Resp_searchdescription> investigationList = [];
  List<Resp_searchdescription> exerciseList = [];
  List<Resp_searchdescription> treatmentList = [];
  List<Resp_searchdescription> examinationList = [];

  late TabController _tabController;

  String? selectedValue;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<List<Resp_searchdescription>> F_getuserapi(String input, String? searchField) async {
    try {
      final response = await dio.post(
        search_description,
        data: {
          'Userid': 2,
          'Search': input,
          'Searchfield': searchField,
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

  void _searchPatients(String input, String? searchField) async {
    if (input.isEmpty) {
      setState(() => prescription = []);
      return;
    }

    setState(() => isLoading = true);

    try {
      final result = await F_getuserapi(input, searchField);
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(
        title: Text(
          "Create Prescription",
          style: TextStyle(
            fontSize: Kh4,
            fontFamily: 'Jost',
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 30),
          Text(
            "👤 Patient: ${widget.appointment.Patientname}",
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),


          const SizedBox(height: 10),

          PE_patient(),
          if (selectedValue != null)
            Text(
              "Confirmed patient ID: $selectedValue",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

          const SizedBox(height: 30),
          Autocomplete<Resp_searchdescription>(
            optionsBuilder: (TextEditingValue tev) {
              if (tev.text.isEmpty) return const Iterable<Resp_searchdescription>.empty();
              if (_debounce?.isActive ?? false) _debounce!.cancel();
              _debounce = Timer(const Duration(milliseconds: 100), () {
                _searchPatients(tev.text.trim(), selectedValue);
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
                  labelText: 'Search',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) {
                  final text = value.trim();

                  final match = prescription.firstWhere(
                        (item) => item.Description.toLowerCase() == text.toLowerCase(),
                    orElse: () => Resp_searchdescription(Id: 0, Description: text),
                  );

                  setState(() {
                    switch (selectedValue) {
                      case "CO":
                        coList.add(match);
                        debugPrint("Saved in CO: ${match.Description} (ID: ${match.Id})");
                        break;
                      case "HO":
                        hoList.add(match);
                        debugPrint("Saved in HO: ${match.Description} (ID: ${match.Id})");
                        break;
                      case "Investigation":
                        investigationList.add(match);
                        debugPrint("Saved in Investigation: ${match.Description} (ID: ${match.Id})");
                        break;
                      case "EXC": // Exercise
                        exerciseList.add(match);
                        debugPrint("Saved in Exercise: ${match.Description} (ID: ${match.Id})");
                        break;
                      case "TRT": // Treatment
                        treatmentList.add(match);
                        debugPrint("Saved in Treatment: ${match.Description} (ID: ${match.Id})");
                        break;
                      case "EXAM": // Examination
                        examinationList.add(match);
                        debugPrint("Saved in Examination: ${match.Description} (ID: ${match.Id})");
                        break;
                      default:
                        debugPrint("⚠ Please select a category from dropdown first!");
                    }

                    // reset after saving
                    controller.clear();
                    selectedItem = null;
                  });
                },
              );
            },
          ),

          const SizedBox(height: 20),

          // 🔹 Tab section in the middle
          TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: "CO"),
              Tab(text: "HO"),
              Tab(text: "Investigation"),
              Tab(text: "Exercise"),
              Tab(text: "Treatment"),
              Tab(text: "Examination"),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildCategoryTab("CO", coList),
                _buildCategoryTab("HO", hoList),
                _buildCategoryTab("Investigation", investigationList),
                _buildCategoryTab("Exercise", exerciseList),
                _buildCategoryTab("Treatment", treatmentList),
                _buildCategoryTab("Examination", examinationList),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget PE_patient() {

    return(

        DropdownButton<String>(
          value: selectedValue,
          hint: const Text("Select Option"),
          items: selectItems.entries.map((entry) {
            return DropdownMenuItem<String>(
              value: entry.key, // 🔹 Save KEY internally
              child: Text(entry.value), // 🔹 Show VALUE as label
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedValue = newValue;
            });
            print("Selected Key: $selectedValue");              // e.g. "CO"
            print("Selected Label: ${selectItems[selectedValue]}"); // e.g. "Chief Complaint"
          },
        )
    );
  }

  /// 🔹 One reusable tab widget for each category
  Widget _buildCategoryTab(String category, List<Resp_searchdescription> list) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          if (list.isEmpty)
            const Text("No items added yet")
          else
            Column(
              children: list.asMap().entries.map((entry) {
                int index = entry.key;
                Resp_searchdescription item = entry.value;

                TextEditingController editController =
                TextEditingController(text: item.Description);

                bool isEditing = item.isEditing ?? false;

                return StatefulBuilder(
                  builder: (context, setInnerState) {
                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🔹 Show Text or TextField based on edit mode
                            !isEditing
                                ? Text(
                              item.Description,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                                : TextField(
                              controller: editController,
                              decoration: const InputDecoration(
                                labelText: "Edit Description",
                                border: OutlineInputBorder(),
                              ),
                            ),

                            const SizedBox(height: 10),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                PopupMenuButton<String>(
                                  onSelected: (value) {
                                    if (value == "edit") {
                                      setInnerState(() {
                                        isEditing = true;
                                      });
                                      debugPrint("Editing: ${item.Description}");
                                    } else if (value == "save") {
                                      setState(() {
                                        list[index] = Resp_searchdescription(
                                          Id: item.Id,
                                          Description: editController.text,
                                          isEditing: false,
                                        );
                                      });
                                      setInnerState(() {
                                        isEditing = false;
                                      });
                                      debugPrint("Saved: ${editController.text}");
                                    } else if (value == "delete") {
                                      setState(() {
                                        list.removeAt(index);
                                      });
                                      debugPrint("Deleted item at index $index");
                                    }
                                  },
                                  itemBuilder: (context) => [
                                    if (!isEditing)
                                      const PopupMenuItem(
                                        value: "edit",
                                        child: Text("Edit"),
                                      ),
                                    if (isEditing)
                                      const PopupMenuItem(
                                        value: "save",
                                        child: Text("Save"),
                                      ),
                                    const PopupMenuItem(
                                      value: "delete",
                                      child: Text("Delete"),
                                    ),
                                  ],
                                  child: const Icon(Icons.more_vert),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}




