import 'package:eazydoctor/appquanty/constSize.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter/material.dart';

class AppBarStyle{
  static String fontFamily = 'Jost';
  static ThemeData darkTheme=ThemeData(
    scaffoldBackgroundColor: Kwhite,
    appBarTheme: AppBarTheme(backgroundColor: KdoctorHeaderBlue,
      centerTitle: true,titleTextStyle: TextStyle(fontWeight:FontWeight.bold,fontSize: Kh5)),
  );
}