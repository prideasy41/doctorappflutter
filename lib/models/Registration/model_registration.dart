
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../appquanty/constSize.dart';
///FOR REFERED BY
class ReferMode{
  final String name;
  final String value;

  ReferMode({
    required this.name,
    required this.value});}

  final List<ReferMode>referTypes=[
    ReferMode(name: 'Doctor', value: 'D'),
    ReferMode(name: 'Other', value: 'O'),
  ];

////For GENDER
class Gendermode{
  final String label;
  final String value;

  Gendermode({
    required this.label,
    required this.value});}

  final List<Gendermode>genderOptions=[
    Gendermode(label: 'Male', value: "male"),
    Gendermode(label: 'Female', value: "female"),
    Gendermode(label: 'Other', value: "other"),
  ];


class RegData{
  final String dob;
  final String genderLabel;
  final String referLabel;

  RegData({
    required this.dob,
    required this.genderLabel,
    required this.referLabel,
  });
}
final newRegdata=RegData(

    genderLabel: 'Gender:',
    referLabel: 'Referred By:',
    dob: 'Date of Birth',
);

class RegTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool isDate;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String?Function(String?)?validator;


  const RegTextField({
    super.key,
    required this.hintText,
    this.controller,
    required this.isDate,
    this.onTap,
    this.keyboardType,
    this.inputFormatters,
    this.validator,

  });
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       const SizedBox(height:5,),
           GestureDetector(
           onTap: isDate ? onTap : null,
             child: AbsorbPointer(
              absorbing: isDate,
               child: Container(
                   decoration: BoxDecoration(
                 border: Border.all(color: Kwhite),
                   borderRadius: BorderRadius.circular(12),),
       child:
        TextFormField(
          validator: validator,
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters:inputFormatters,
          decoration: InputDecoration(
                labelText: hintText,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                labelStyle: TextStyle(color: Kdark,fontSize: Kh5,fontWeight: FontWeight.w500),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: const BorderSide(color:Colors.white)
          ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: const BorderSide(color: Kdark, width: 1),
            ),

          isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            suffixIcon: isDate
                ? Icon(Icons.calendar_month, color: Kdark)
                : null,),
        ),
             ),
           ),
    ),
    ],
    ),
    );
  }
}