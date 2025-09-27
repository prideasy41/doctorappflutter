import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import '../../../../appquanty/Hints.dart';
import '../../../../appquanty/constSize.dart';
import '../../../../client/dio_client.dart';
import '../../../../const/api.dart';
import '../../../../models/Prescription/Model_prescription.dart';
import '../../../package/model/package_resp.dart';
import '../../prescriptionstore.dart';

class Prescriptionlistpage extends StatefulWidget {
  const Prescriptionlistpage({super.key});
  @override
  State<Prescriptionlistpage> createState() => _PrescriptionlistpageState();
}

class _PrescriptionlistpageState extends State<Prescriptionlistpage> {

  String? selectedMode;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(title: Text("Prescription list",
        style: TextStyle(fontSize: Kh4, fontFamily: 'Jost',
            fontWeight: FontWeight.bold),),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,),
      body: SingleChildScrollView(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(width: 10), // spacing between buttons
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor:
                selectedMode == MODE_TRT ? KdoctorHeaderBlue : Colors.grey[400],
                foregroundColor:
                selectedMode == MODE_TRT ? Kdark : Kblack,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                print(MODE_TRT);
                onSelected(MODE_TRT);
              },
              child: const Text("TRT"),
            ),

            const Text("Treatment List:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...PrescriptionStore.trtList.map((t) => Text("- ${t.Description}")),
          ],
        ),
      ),
    );
  }

  onSelected(mode){

    return(
          Text(
            "Selected: $selectedMode",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
    );
  }
}