import 'dart:convert';

import 'package:eazydoctor/appquanty/Hints.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../appquanty/VlaidationFile.dart';
import '../../appquanty/constSize.dart';
import '../Registration/model_registration.dart';

const String MODE_CO="CO";
const String MODE_HO="HO";
const String MODE_EXAM="EXM";
const String MODE_TRT="TREATMENT";
const String MODE_EXC="EXC";

class CustomAppointMode extends StatelessWidget {
  final String?selectedMode;
  final Function(String)onSelected;

  const CustomAppointMode({
    super.key,
    required this.selectedMode,
    required this.onSelected,
  });



  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor:
              selectedMode == MODE_CO ? KdoctorHeaderBlue: Colors.grey[400],
              foregroundColor:
              selectedMode == MODE_CO ? Kdark : Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {onSelected(MODE_CO);},
            child: const Text("CO"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor:
              selectedMode == MODE_HO ? KdoctorHeaderBlue : Colors.grey[400],
              foregroundColor: selectedMode == MODE_HO ? Kblack: Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),),
            ),
            onPressed: () {onSelected(MODE_HO);},
            child: const Text("HO"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor:
              selectedMode == MODE_EXAM ? KdoctorHeaderBlue : Colors.grey[400],
              foregroundColor: selectedMode == MODE_EXAM ? Kblack: Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),),
            ),
            onPressed: () {onSelected(MODE_EXAM);},
            child: const Text("EXM"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor:
              selectedMode == MODE_TRT ? KdoctorHeaderBlue : Colors.grey[400],
              foregroundColor: selectedMode == MODE_TRT ? Kblack: Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),),
            ),
            onPressed: () {onSelected(MODE_TRT);},
            child: const Text("TRT"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: selectedMode == MODE_EXC ? KdoctorHeaderBlue : Colors.grey[400],
              foregroundColor: selectedMode == MODE_EXC ? Kblack: Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              print("Selected Mode: $MODE_EXC");   // 👈 prints to console
              onSelected(MODE_EXC);                 // keep your callback too
            },
            child: const Text("EXC"),
          ),
        ),
      ],
    );
  }
}