import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../bloc/createpatient_bloc.dart';
import '../bloc/createpatient_event.dart';
import '../bloc/createpatient_state.dart';

import '../service/createpatient_service.dart';

import '../model/createpatient_model.dart';

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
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

// import '../model/createappointmentmodel.dart';
import 'package:collection/collection.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class PatientAddPage extends StatefulWidget {

  const PatientAddPage({super.key});

  @override
  State<PatientAddPage> createState() => _PatientAddPageState();
}

class _PatientAddPageState extends State<PatientAddPage> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  Uint8List? _imageBytes;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final TextEditingController secondarymobileController =
  TextEditingController();

  final TextEditingController referenceController = TextEditingController();

  final TextEditingController referencetypeController = TextEditingController();

  String? selectedGender;
  DateTime? selectedDate;

  String? selectedMode;

  Map<String, dynamic>? _formPreview;

  @override
  void dispose() {
    usernameController.dispose();
    addressController.dispose();
    mobileController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> _takePhoto() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      final bytes = await photo.readAsBytes();
      setState(() => _imageBytes = bytes);
    }
  }

  Future<Uint8List> compressImage(Uint8List bytes) async {
    return await FlutterImageCompress.compressWithList(
      bytes,
      minWidth: 800,
      minHeight: 800,
      quality: 70,
    );
  }

  FormData buildFormData(Uint8List bytes) {

    String formattedDate = selectedDate!.toIso8601String().split('T')[0];

    return FormData.fromMap({
      "patientname": usernameController.text,
      "address": addressController.text,
      "gender": selectedGender ?? "Male",
      "contactno": mobileController.text,
      "emailid": emailController.text,
      "secondarycontactno": secondarymobileController.text,
      "dob": formattedDate,
      "userid": 2,
      "referencetype": referencetypeController.text,
      "referencename": referenceController.text,
      "file": MultipartFile.fromBytes(bytes, filename: "photo.jpg"),
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PatientBloc(PatientService()),
      child: Scaffold(
        appBar: AppBar(title: const Text("Add Patient")),
        body: BlocConsumer<PatientBloc, PatientState>(
          listener: (context, state) {
            if (state is PatientSubmissionSuccess) {

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Patient added successfully")),
              );

              // Pop after a short delay
              Future.delayed(const Duration(seconds: 1), () {
                Navigator.pop(context, true);
              });
              // Navigator.pop(context, true);


            } else if (state is PatientSubmissionFailure) {
              print("2");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error: ${state.message}")),
              );
            }
          },
          builder: (context, state) {
            if (state is PatientLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _imageBytes != null
                        ? CircleAvatar(
                      radius: 60,
                      backgroundImage: MemoryImage(_imageBytes!),
                    )
                        : CircleAvatar(radius: 60, child: Icon(Icons.camera_alt)),
                    TextButton(onPressed: _takePhoto, child: const Text("Take Photo")),

                    const SizedBox(height: 30),
                    PE_Username(),
                    const SizedBox(height: 30),
                    PE_address(),
                    const SizedBox(height: 20),

                    Text(
                      "Gender:",
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),

                    /// ✅ Radio buttons for selecting mode
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text("M"),
                            value: "Male",
                            groupValue: selectedMode,
                            onChanged: (value) {
                              setState(() {
                                selectedMode = value;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text("F"),
                            value: "Female",
                            groupValue: selectedMode,
                            onChanged: (value) {
                              setState(() {
                                selectedMode = value;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text("O"),
                            value: "Others",
                            groupValue: selectedMode,
                            onChanged: (value) {
                              setState(() {
                                selectedMode = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text("Selected mode: ${selectedMode ?? 'None'}"),

                    const SizedBox(height: 30),
                    PE_mobile(),

                    const SizedBox(height: 30),
                    PE_email(),
                    // const SizedBox(height: 30),
                    // AppointmentDate(),
                    // TextFormField(controller: usernameController, decoration: const InputDecoration(labelText: "Name")),
                    // TextFormField(controller: addressController, decoration: const InputDecoration(labelText: "Address")),
                    const SizedBox(height: 30),
                    PE_secondarymobile(),

                    const SizedBox(height: 30),
                    PE_Referenctype(),

                    const SizedBox(height: 30),
                    PE_Referencename(),
                    // TextFormField(controller: mobileController, decoration: const InputDecoration(labelText: "Mobile")),
                    // TextFormField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
                    const SizedBox(height: 10),
                    AppointmentDate(),
                    // Row(
                    //   children: ["Male", "Female", "Other"].map((gender) {
                    //     return Expanded(
                    //       child: RadioListTile<String>(
                    //         title: Text(gender),
                    //         value: gender,
                    //         groupValue: selectedGender,
                    //         onChanged: (value) => setState(() => selectedGender = value),
                    //       ),
                    //     );
                    //   }).toList(),
                    // ),
                    // TextButton(
                    //   onPressed: pickDate,
                    //   child: Text(selectedDate == null ? "Select DOB" : selectedDate!.toLocal().toString().split(" ")[0]),
                    // ),
                    if (_formPreview != null) ...[
                      const SizedBox(height: 20),
                      const Text(
                        "📦 FormData Preview",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      ..._formPreview!.entries.map((e) => Text("${e.key}: ${e.value}")),
                    ],
                    const SizedBox(height: 20),
                    ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate() &&
                              _imageBytes != null &&
                              selectedDate != null) {
                            final freshBytes = await compressImage(_imageBytes!);
                            final formData = buildFormData(freshBytes);

                            context.read<PatientBloc>().add(SubmitPatient(formData, freshBytes));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Complete all fields and take photo")),
                            );
                          }
                        },
                      child: const Text("Submit"),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Widget AppointmentDate() {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
  //     child: CustomDateField(selectedDate: selectedDate, onTap: pickDate),
  //   );
  // }

  Widget PE_Username() {
    return (TextFormField(
      controller: usernameController,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your name',
      ),
    ));
  }

  Widget PE_address() {
    return (TextFormField(
      controller: addressController,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter address',
        labelText: 'Enter address',
      ),
    ));
  }

  Widget PE_mobile() {
    return (TextFormField(
      controller: mobileController,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter mobile',
        labelText: 'Enter mobile',
      ),
    ));
  }

  Widget PE_email() {
    return (TextFormField(
      controller: emailController,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter email',
        labelText: 'Enter email',
      ),
    ));
  }

  Widget PE_Referencename() {
    return (TextFormField(
      controller: referenceController,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter reference',
      ),
    ));
  }

  Widget PE_Referenctype() {
    return (TextFormField(
      controller: referencetypeController,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter reference type',
      ),
    ));
  }

  Widget PE_secondarymobile() {
    return (TextFormField(
      controller: secondarymobileController,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter secondary mobile',
        labelText: 'Enter secondary mobile',
      ),
    ));
  }

  Widget AppointmentDate() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
      child: CustomDateField(selectedDate: selectedDate, onTap: pickDate),
    );
  }
}
