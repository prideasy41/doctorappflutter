import 'dart:convert';

import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:eazydoctor/models/Appointment/Model_appointmentpage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../appquanty/Hints.dart';
import '../../../appquanty/constSize.dart';
import '../../home/ui/home.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class Appointmentpage extends StatefulWidget {
  const Appointmentpage({super.key});

  @override
  State<Appointmentpage> createState() => _AppointmentpageState();
}

class _AppointmentpageState extends State<Appointmentpage> {

  String? selectedValue;
  String? selectedMode;

  DateTime?selectedDate;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(title: Text("Create Appointments",
        style: TextStyle(fontSize: Kh4, fontFamily: 'Jost',
            fontWeight: FontWeight.bold),),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   'Registration',
            //   style: TextStyle(color: Colors.black),
            // ),
            // const SizedBox(height: 30),
            // PE_Username(),
            Text(
              'Select Doctor:', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            PE_doctor(),
            const SizedBox(height: 30),
            Text(
              'Appointment date', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            AppointmentDate(),
            Text(
              'Pick a slot:', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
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
            ),


            const SizedBox(height: 30),
            Text(
              'Appointment mode', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),


        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor:
                selectedMode == MODE_CALL ? KdoctorHeaderBlue : Colors.grey[400],
                foregroundColor:
                selectedMode == MODE_CALL ? Kdark : Kblack,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                onSelected(MODE_CALL);
              },
              child: const Text("Call"),
            ),
            const SizedBox(width: 10), // spacing between buttons
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor:
                selectedMode == MODE_WALKIN ? KdoctorHeaderBlue : Colors.grey[400],
                foregroundColor:
                selectedMode == MODE_WALKIN ? Kdark : Kblack,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                onSelected(MODE_WALKIN);
              },
              child: const Text("Walk-in"),
            ),
          ],
        ),

            const SizedBox(height: 30),
            PE_Weight(),

            const SizedBox(height: 30),
            PE_Bloodpressure(),
            const SizedBox(height: 30),
            PE_Bloodpressure(),
            const SizedBox(height: 30),
            PE_btn_submit( label: 'Submit')
          ],
        ),
      ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: KdarkText,
          selectedItemColor: KdoctorHeaderBlue,
          elevation: 1,
          currentIndex: 1,
          onTap: (value) {
            if (value == 0) {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => Homepage()),
              // );
            } else if (value == 2) {

            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled, size: 30),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_add_alt_1_sharp, size: 30),
              label: 'Create Appointment',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_add_alt_1_sharp, size: 30),
              label: 'List',
            ),
          ],
        )
    );
  }

  onSelected(mode){

  }

  Widget AppointmentDate(){
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9,horizontal: 10),
      child: CustomDateField(
          selectedDate: selectedDate,
          onTap: pickDate),
    );}


  Widget PE_Weight() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter weight',
      ),
    ));
  }

  Widget PE_Bloodpressure() {
    return (TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter bloodpressure',
      ),
    ));
  }

  onPressed(){

  }

  Widget PE_doctor(){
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

  Widget PE_btn_submit( { required String label,
    Color backgroundColor=KdoctorHeaderBlue,
    double borderRadius=5.0}) {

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
}