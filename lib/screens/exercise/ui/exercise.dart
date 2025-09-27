import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:eazydoctor/screens/home/ui/home.dart';

import '../../../appquanty/Hints.dart';
import '../../../appquanty/constSize.dart';

class Exercisepage extends StatefulWidget {
  const Exercisepage({super.key});

  @override
  State<Exercisepage> createState() => _ExercisepageState();
}

class _ExercisepageState extends State<Exercisepage> {

  String? selectedValue;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      appBar: AppBar(title: Text("Create Exercise",
        style: TextStyle(fontSize: Kh4, fontFamily: 'Jost',
            fontWeight: FontWeight.bold),),
        backgroundColor: KdoctorHeaderBlue,
        centerTitle: true,),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Search Patient:', // This is your label
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            PE_Patient(),

            const SizedBox(height: 30),

            PE_details(),

            const SizedBox(height: 30),
            Note(),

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
              label: 'Create Patient',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_add_alt_1_sharp, size: 30),
              label: 'List',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_add_alt_1_sharp, size: 30),
              label: 'History',
            ),
          ],
        )
    );
  }
  Widget PE_Patient(){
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


  onPressed(){

  }

  Widget  PE_details(){
      return Card(
        shape: OutlineInputBorder(borderSide: BorderSide(color: Kdark)),
        color: Kwhite,
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 2, vertical:10),
        child:Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('doctorname',style: TextStyle(color: Ktext,fontSize: KfontXs,fontFamily: 'Jost'),),
              Text('attendingDoctor',style: TextStyle(color: Ktext,fontSize: KfontXs,fontFamily: 'Jost'),),
              Text('no_of_days',style: TextStyle(color: Ktext,fontSize: KfontXs,fontFamily: 'Jost'))
            ],
          ),
        ) ,
      );
  }

  Widget Note() {
    final TextEditingController noteController;

    return Container(
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(color: Kdark),
        borderRadius: BorderRadius.circular(5),
      ),
      child: TextField(

        maxLines: null,
        expands: true,
        decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
            ),
            border: InputBorder.none,
            hintText: NoteHint,
            hintStyle: TextStyle(fontSize: KfontSm,color: Ktext,fontFamily: 'Jost')
        ),
      ),
    );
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