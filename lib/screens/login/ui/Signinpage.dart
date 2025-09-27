import 'dart:convert';

import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:eazydoctor/utils/theme_extensions.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../app_config/style.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../appquanty/constSize.dart' show Kh2, Kh4, Kh5, KradiusLg;

import '../../home/ui/home.dart';
import 'package:http/http.dart' as http;

class LoginUI extends ConsumerStatefulWidget {
  const LoginUI({super.key, this.onTap});


  final Function()? onTap;

  @override
  ConsumerState<LoginUI> createState() => LoginUIState();
}

// final data = newsignindata;
class LoginUIState extends ConsumerState<LoginUI> {
  // Future<void> fetchCaptcha() async {
  //   try {
  //     final response = await APIService.instance.request(
  //       '/v1/common/getcaptcha',
  //       DioMethod.post,
  //       contentType: 'application/json',
  //     );
  //     final data = response.data;
  //     setState(() {
  //       captchaId = data['captchid'];
  //       final base64str = data['image'].split(',').last;
  //       captchaUrl = base64str;
  //     });
  //   } catch (e) {
  //     print('Failed to Load Captcha: $e');
  //   }
  // }

  // void testInternet() async {
  //   var response = await http.get(Uri.parse("https://google.com"));
  //   print("Status code: ${response.statusCode}");
  // }


  Future<void> testInternet(BuildContext context) async {
    var response = await http.get(Uri.parse("https://google.com"));

    // Show alert with status code
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Internet Test"),
        content: Text("Status code: ${response.statusCode}"),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // var locale = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(
        title: const Text(
          "Login",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideDuration: const Duration(milliseconds: 300),
        slideCurve: Curves.linearToEaseOut,
        child: ListView(
          children: [
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(KradiusLg),
                      bottomLeft: Radius.circular(KradiusLg),
                    ),
                    child: Image.asset(
                      'assets/images/doctorimg.png',
                      height: MediaQuery.of(context).size.height * 0.30,
                      width: MediaQuery.of(context).size.width,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Sign In To Your Account",
                      style: TextStyle(fontSize: Kh2, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Welcome Back! You've Been Missed!",
                      style: TextStyle(color: Colors.grey, fontSize: Kh5),
                    ),
                  ),
                  const SizedBox(height: 30),
                  PE_Username(),
                  const SizedBox(height: 30),
                  PE_password(),


                  const SizedBox(height: 30),
                  ss(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _OnSubmit() {
    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(builder: (_) => const Homepage()),
    // );
  }

  Widget ss(){
    // return(ElevatedButton(
    //   onPressed: () => testInternet(context),
    //   child: const Text("Check Internet"),
    // ),
    // );
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,

      child: ElevatedButton(
        onPressed: () => testInternet(context),
        child: const Text("Check Internet"),
      ),
    );
  }

  Widget PE_Username(){
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your username',
      ),
    ));
  }

  Widget PE_password() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter password',
        labelText: 'Enter password',
      ),
    ));
  }

  Widget PE_btn_submit( { required String label,
    Color backgroundColor=KdoctorHeaderBlue,
    double borderRadius=5.0}) {

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,

      child: ElevatedButton(
        onPressed: _OnSubmit,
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
}
