import 'dart:async';

import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../../../appquanty/constSize.dart';
import '../../../../../appquanty/constantcolor.dart';
import '../../../../../client/dio_client.dart';
import '../../../../../const/api.dart';

import '../../../../../models/Package/model_packages.dart';
import '../../../../home/ui/home.dart';
import '../../listappointment/model/Appointment_response.dart';
import '../../p_list/model/p_list_model.dart';
import '../model/package_resp.dart';

class Packagepage extends StatefulWidget {
  // const Packagepage({super.key});
  // final Resp_plist patientlist;

   final Resp_recieption_appointmentlist? patientlist;
  const Packagepage({Key? key, required this.patientlist});

  @override
  State<Packagepage> createState() => _PackagepageState();
}

class _PackagepageState extends State<Packagepage> {
  Resp_searchdescription? selectedItem;
  List<Resp_searchdescription> prescription = [];
  bool isLoading = false;
  Timer? _debounce;

  List<Resp_SelectedPackageData> package_data = [];
  bool isLoadingPackage = true;

  Resp_SelectedPackageData? _selectedPackage; // selected package

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _remarkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadPackage();
  }

  Future<List<Resp_SelectedPackageData>> F_getpackageapi() async {
    try {
      final response = await dio.post(
        package_list,
        data: {
          'Userid': 2,
        },
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          return (response.data as List)
              .map((e) => Resp_SelectedPackageData.fromJson(e))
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

  Future<void> _loadPackage() async {
    try {
      final result_slot = await F_getpackageapi();

      setState(() {
        package_data = result_slot;
        isLoadingPackage = false;
      });
    } catch (e) {
      setState(() {
        isLoadingPackage = false;
      });
    }
  }

  Future<void> _submitConvertPackage() async {

    if (_selectedPackage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a package")),
      );
      return;
    }

    final payload={
      "Appointmentid": 5329,
      "Packageid": _selectedPackage?.packageId,
      "Packagename": _selectedPackage?.packageName,
      "Userid": 2
    };

    if (_formKey.currentState!.validate()) {
      try {
        final response = await dio.post(
          iu_package, // <-- your API endpoint here
          data: payload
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
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _remarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(
        title: Text(
          "Convert Package",
          style: TextStyle(
            fontSize: Kh4,
            fontFamily: 'Jost',
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey, // form key
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              Text(
                "👤 Patient: ${widget.patientlist?.Patientname}",
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Package Selection
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: package_data.length,
                shrinkWrap: true,
                itemBuilder: (_, int index) {
                  final pkg = package_data[index];
                  final isSelected = _selectedPackage == pkg;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedPackage = pkg;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.blue.withOpacity(0.1)
                            : Colors.white,
                        border: Border.all(
                          color: isSelected ? Colors.blue : Colors.grey,
                          width: isSelected ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Package: ${pkg.packageName}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("No of Days: ${pkg.noOfDays}"),
                          Text("Free Days: ${pkg.freeDays}"),
                          Text("Per Day Cost: ${pkg.perDayCost}"),
                          Text("Amount: ${pkg.amount}"),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Remarks Field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextFormField(
                  controller: _remarkController,
                  decoration: const InputDecoration(
                    labelText: "Remarks (optional)",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value != null && value.length > 100) {
                      return "Remarks should be less than 100 characters";
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Submit button
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                width: MediaQuery.of(context).size.width,
                child: ElevatedButton(
                  onPressed: _submitConvertPackage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: KdoctorHeaderBlue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5)),
                  ),
                  child: Text(
                    'Convert Package',
                    style: TextStyle(
                        color: Kdark, fontFamily: 'Jost', fontSize: Kh4),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}