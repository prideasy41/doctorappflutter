import 'package:flutter/material.dart';

const KFarmergreen = Color(0xff10ab2f);
const KFarmerblack = Colors.black;
const KFarmerwhite = Colors.white;

class AppTheme {
  static String fontFamily = 'Poppins';
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: KFarmerblack,
    primaryColor: KFarmergreen,
    fontFamily: fontFamily,


    ///appBar theme
    appBarTheme: const AppBarTheme(
      elevation: 0,
      color: KFarmerblack,
    ),

    ///text theme
    textTheme: const TextTheme(
      titleSmall: TextStyle(),
      titleLarge: TextStyle(),
      bodyLarge: TextStyle(),
      labelLarge: TextStyle(),
      bodySmall: TextStyle(
        color: Color(0xff484d4d),
      ),
    ),
    colorScheme: ColorScheme.fromSwatch(
      // backgroundColor: const Color(0xff121313),
      brightness: Brightness.dark,
    ),
  );

  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: KFarmerwhite,
    primaryColor: KFarmergreen,
    primaryColorLight: KFarmerwhite,
    fontFamily: fontFamily,
    hintColor: const Color(0xffbfc4c1),

    ///appBar theme
    appBarTheme: const AppBarTheme(
      elevation: 0,
      color: KFarmergreen,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: KFarmerwhite,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      iconTheme: IconThemeData(
        color: KFarmerwhite,
      ),
    ),

    ///text theme
    textTheme: const TextTheme(
      titleSmall: TextStyle(),
      titleLarge: TextStyle(),
      bodyLarge: TextStyle(),
      labelLarge: TextStyle(),
      bodySmall: TextStyle(
        color: Color(0xff464646),
      ),
    ).apply(
      bodyColor: const Color(0xff5d5d5d),
    ),
    colorScheme: ColorScheme.fromSwatch(
      backgroundColor: KFarmerwhite,
      brightness: Brightness.light,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: KFarmerblack,
    ),
  );
}


// class AppColors {
//   static const Color farmerColor = Color(0xFF5B61F4);
//   static const Color white = Colors.white;
//   static const Color lightGray = Color(0xFFE9F6EE);
//   static const Color black = Color.fromARGB(255, 0, 0, 0);
//   static const Color scaffoldSecondaryDark = Color(0xFF1C1F26);
//   static const Color darkGray = Color.fromARGB(255, 46, 46, 46);
// }


/// NAME         SIZE  WEIGHT  SPACING
/// headline1    96.0  light   -1.5
/// headline2    60.0  light   -0.5
/// headline3    48.0  regular  0.0
/// headline4    34.0  regular  0.25
/// headline5    24.0  regular  0.0
/// headline6    20.0  medium   0.15
/// subtitle1    16.0  regular  0.15
/// subtitle2    14.0  medium   0.1
/// body1        16.0  regular  0.5   (bodyText1)
/// body2        14.0  regular  0.25  (bodyText2)
/// button       14.0  medium   1.25
/// caption      12.0  regular  0.4
/// overline     10.0  regular  1.5
