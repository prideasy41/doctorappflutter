
import 'dart:core';




/////VALIDTION FOR NAME
class Validation {
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    return null;
  }


/////VALIDATION FOR loginNAME////

  static String? validateLoginName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    return null;
  }



/////VALIDATION FROR EMAIL
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }
  ////VALIDATATION FOR PASSWORD/////
  static String? validatePassword(String? value){
    if (value == null || value.isEmpty) {
      return 'Please enter a password.';
    }
    // if (value.length < 8) {
    //   return 'Password must be at least 8 characters long.';
    // }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain an uppercase letter.';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain a lowercase letter.';
    }
    if (!RegExp(r'\d').hasMatch(value)) {
      return 'Password must contain a number.';
    }
    // if (!RegExp(r'[@$!%*?&]').hasMatch(value)) {
    //   return 'Password must contain a special character (@\$!%*?&).';
    // }
    if (value.contains(' ')) {
      return 'Password must not contain spaces.';
    }
    return null;
  }
/////VALIDATON FOR Mobile NUMBER
  static String? validateMobile(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile number is required';
    }
    if (value.length != 10) {
      return 'Mobile number must be 10 digits';
    }
    return null;
  }

  ///Validation for Amount///
  static String? validationAmount(String?value){
    if (value == null || value.trim().isEmpty) {
      return 'Please enter an amount';
    }
    final number = double.tryParse(value);
    if (number == null || number <= 0) {
      return 'Enter a valid amount';
    }
    return null;
  }
}


