import 'package:eazydoctor/appquanty/Hints.dart';
import 'package:eazydoctor/appquanty/VlaidationFile.dart';

// import 'package:eazydoctor/model/Appointment/Model_appointmentpage.dart';
import 'package:eazydoctor/models/payments/Model_paymentScreen.dart';
import 'package:eazydoctor/models/payments/Reciept_ListPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../appquanty/constSize.dart';
import '../../../../../appquanty/constantcolor.dart';

// import '../../../models/Prescription/model_createPrescription.dart';
import '../../../../../components/customDateField.dart';
import '../../../../../models/Package/model_packages.dart';
import '../../../../home/ui/home.dart';
import '../../listappointment/model/Appointment_response.dart';
import '../../p_list/model/p_list_model.dart';

import 'package:eazydoctor/appquanty/constantcolor.dart';
import '../../prescriptionlist/model/prescriptionlist_model.dart';
import '../model/reciept_model.dart';
import 'package:eazydoctor/screens/dashboard/recieptionistdashboard/p_list/model/p_list_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../appquanty/Hints.dart';
import '../../../../../appquanty/constSize.dart';
import '../../../../../client/dio_client.dart';
import '../../../../../const/api.dart';
import '../../../../home/ui/home.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class Recieptpage extends StatefulWidget {
  // const Recieptpage({super.key});

  // final Resp_plist patientlist;
  // final Person patientlist;

  // final Resp_recieption_appointmentlist patientlist;


  final Resp_plist? patientlist_list;


  const Recieptpage({Key? key, required this.patientlist_list});


  @override
  State<Recieptpage> createState() => _RecieptpageState();
}

class _RecieptpageState extends State<Recieptpage> {
  String? selectedValue;
  String? selectedMode;
  DateTime?selectedDate;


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

  Future<void>pickDate()async{
    final appointDate=await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),);
    if(appointDate!=null){
      setState(() {
        selectedDate=appointDate;
      });
    }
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

  Widget AppointmentDate(){
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9,horizontal: 10),
      child: CustomDateFieldReciept(
          selectedDate: selectedDate,
          onTap: pickDate),
    );}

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
            //
            //   const SizedBox(height: 30),
            //   Text(
            //     "👤 Patient: ${widget.patientlist.Patientname}",
            //     style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            //   ),
            //
            //   Padding(
            //     padding: const EdgeInsets.all(8.0),
            //     child: TextField(
            //       controller: _searchController,
            //       decoration: const InputDecoration(
            //         labelText: 'Search',
            //         border: OutlineInputBorder(),
            //       ),
            //     ),
            //   ),
            //   // Expanded(
            //   //   child: ListView.builder(
            //   //     itemCount: _filteredItems.length,
            //   //     itemBuilder: (context, index) {
            //   //       return ListTile(
            //   //         title: Text(_filteredItems[index]),
            //   //       );
            //   //     },
            //   //   ),
            //   // ),
                const SizedBox(height: 30),
                Text(
                  "👤 Patient: ${widget.patientlist_list?.Patientname}",
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              // Text(
              //   'Select Patient:', // This is your label
              //   style: TextStyle(
              //     fontSize: 16,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              // PE_Patient(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomCard(
                  doctname: 'Doctor: ',
                  Pid: 'Prescription id: ',
                  AppointDate: 'Appointment date: ',
                  bp: 'BP: ',
                  wgt: 'Weight: ',
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildPaymentButton("Debitcard"),
                  const SizedBox(width: 10),
                  _buildPaymentButton("Cash"),
                  const SizedBox(width: 10),
                  _buildPaymentButton("UPI"),
                  const SizedBox(width: 10),
                  _buildPaymentButton("Cheque"),
                ],
              ),

              const SizedBox(height: 30),
              PE_Amount(),
              const SizedBox(height: 30),
              PE_Description(),
              const SizedBox(height: 30),
              // Text(
              //   'Appointment date', // This is your label
              //   style: TextStyle(
              //     fontSize: 16,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              AppointmentDate(),
              // const SizedBox(height: 30),
              // TextField(
              //   controller: _searchController,
              //   decoration: const InputDecoration(
              //     labelText: 'Search',
              //     border: OutlineInputBorder(),
              //   ),
              // ),
              // Expanded(
              //   child: ListView.builder(
              //     itemBuilder: (BuildContext context, int index) {
              //       return const ListTile(
              //         title: Text('HElloo'),
              //       );
              //     },
              //   ),
              // ),
              // PE_btn_submit(label: 'Submit')
              const SizedBox(height: 30),
              PE_btn_submit( label: 'Submit')
            ],
            // crossAxisAlignment: CrossAxisAlignment.start,
            // children: [
            //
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

  Widget _buildPaymentButton(String mode) {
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
