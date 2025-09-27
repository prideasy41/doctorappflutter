import 'package:eazydoctor/appquanty/Hints.dart';
import 'package:eazydoctor/appquanty/VlaidationFile.dart';

// import 'package:eazydoctor/model/Appointment/Model_appointmentpage.dart';
import 'package:eazydoctor/models/payments/Model_paymentScreen.dart';
import 'package:eazydoctor/models/payments/Reciept_ListPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../appquanty/constSize.dart';
import '../../../appquanty/constantcolor.dart';

// import '../../../models/Prescription/model_createPrescription.dart';
import '../../dashboard/recieptionistdashboard/p_list/model/p_list_model.dart';
import '../../home/ui/home.dart';

class Recieptpage extends StatefulWidget {
  const Recieptpage({super.key});



  @override
  State<Recieptpage> createState() => _RecieptpageState();
}

class _RecieptpageState extends State<Recieptpage> {
  String? selectedValue;
  String? selectedMode;

  final TextEditingController _searchController = TextEditingController();
  List<String> _allItems = ['Apple', 'Banana', 'Orange', 'Grape', 'Mango'];
  List<String> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    _filteredItems = _allItems; // Initialize with all items
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredItems = _allItems;
      } else {
        _filteredItems = _allItems
            .where((item) => item.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Kwhite,
        appBar: AppBar(
          title: Text(
            "Payments",
            style: TextStyle(
                fontSize: Kh4, fontFamily: 'Jost', fontWeight: FontWeight.bold),
          ),
          backgroundColor: KdoctorHeaderBlue,
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: 'Search',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              // Expanded(
              //   child: ListView.builder(
              //     itemCount: _filteredItems.length,
              //     itemBuilder: (context, index) {
              //       return ListTile(
              //         title: Text(_filteredItems[index]),
              //       );
              //     },
              //   ),
              // ),
            ],
            // crossAxisAlignment: CrossAxisAlignment.start,
            // children: [
            //   Text(
            //     'Select Patient:', // This is your label
            //     style: TextStyle(
            //       fontSize: 16,
            //       fontWeight: FontWeight.bold,
            //     ),
            //   ),
            //   PE_Patient(),
            //   Row(
            //     mainAxisAlignment: MainAxisAlignment.start,
            //     children: [
            //       TextButton(
            //         style: TextButton.styleFrom(
            //           backgroundColor: selectedMode == 'Debitcard'
            //               ? KdoctorHeaderBlue
            //               : Colors.grey[400],
            //           foregroundColor:
            //               selectedMode == 'Debitcard' ? Kdark : Kblack,
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //         ),
            //         onPressed: () {},
            //         child: const Text("Debitcard"),
            //       ),
            //       const SizedBox(width: 10), // spacing between buttons
            //       TextButton(
            //         style: TextButton.styleFrom(
            //           backgroundColor: selectedMode == 'Cash'
            //               ? KdoctorHeaderBlue
            //               : Colors.grey[400],
            //           foregroundColor: selectedMode == 'Cash' ? Kdark : Kblack,
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //         ),
            //         onPressed: () {},
            //         child: const Text("Cash"),
            //       ),
            //       const SizedBox(width: 10), // spacing between buttons
            //       TextButton(
            //         style: TextButton.styleFrom(
            //           backgroundColor: selectedMode == 'UPI'
            //               ? KdoctorHeaderBlue
            //               : Colors.grey[400],
            //           foregroundColor: selectedMode == 'UPI' ? Kdark : Kblack,
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //         ),
            //         onPressed: () {},
            //         child: const Text("UPI"),
            //       ),
            //       const SizedBox(width: 10), // spacing between buttons
            //       TextButton(
            //         style: TextButton.styleFrom(
            //           backgroundColor: selectedMode == 'Cheque'
            //               ? KdoctorHeaderBlue
            //               : Colors.grey[400],
            //           foregroundColor:
            //               selectedMode == 'Cheque' ? Kdark : Kblack,
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //         ),
            //         onPressed: () {},
            //         child: const Text("Cheque"),
            //       ),
            //     ],
            //   ),
            //   const SizedBox(height: 30),
            //   PE_Amount(),
            //   const SizedBox(height: 30),
            //   PE_Description(),
            //   const SizedBox(height: 30),
            //   TextField(
            //     controller: _searchController,
            //     decoration: const InputDecoration(
            //       labelText: 'Search',
            //       border: OutlineInputBorder(),
            //     ),
            //   ),
            //   Expanded(
            //     child: ListView.builder(
            //       itemBuilder: (BuildContext context, int index) {
            //         return const ListTile(
            //           title: Text('HElloo'),
            //         );
            //       },
            //     ),
            //   ),
            //   PE_btn_submit(label: 'Submit')
            // ],
          ),
        ));
  }

  Widget PE_btn_submit(
      {required String label,
      Color backgroundColor = KdoctorHeaderBlue,
      double borderRadius = 5.0}) {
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

  Widget PE_Patient() {
    return (DropdownButton<String>(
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

  Widget PE_Amount() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter Amount',
      ),
    ));
  }

  Widget PE_Description() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter Description',
      ),
    ));
  }

  onPressed() {}
}
