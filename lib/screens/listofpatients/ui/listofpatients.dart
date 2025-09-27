import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../appquanty/constSize.dart';
import '../../../appquanty/constantcolor.dart';

class Patientlistpage extends StatefulWidget {
  const Patientlistpage({super.key});
  @override
  State<Patientlistpage> createState() => _PatientlistpageState();
}

class _PatientlistpageState extends State<Patientlistpage> {

  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(title: Text("Patient list",
        style: TextStyle(fontSize: Kh4, fontFamily: 'Jost',
            fontWeight: FontWeight.bold),),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Search patient:', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            PE_patient(),
          ],
        ),
      ),
    );
  }

  Widget PE_patient(){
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
}