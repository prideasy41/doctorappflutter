import'package:flutter/material.dart';
import '../appquanty/constSize.dart';
import '../appquanty/constantcolor.dart';


////FOR BUTTONS/////
Widget PE_ElevatedButton({
  required VoidCallback onPressed,
  required String label,
  Color backgroundColor=KdoctorHeaderBlue,
  double borderRadius=5.0,}){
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
        style: const TextStyle(color: Kwhite, fontSize: Kh4),
      ),
    ),
  );
}



