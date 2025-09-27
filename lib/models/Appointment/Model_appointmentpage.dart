import 'dart:convert';

import 'package:eazydoctor/appquanty/Hints.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../appquanty/VlaidationFile.dart';
import '../../appquanty/constSize.dart';
import '../Registration/model_registration.dart';

class Doctorlist{
  String doctorname;

  Doctorlist({
      required this.doctorname,
});

  factory Doctorlist.fromJson(Map<String, dynamic> json) {
    return Doctorlist(
       doctorname:json["name"],);
  }
}
Future<List<Doctorlist>> loadDoctorsFromJson() async {
  String jsonString = await rootBundle.loadString('assets/jsonFiles/Doctorlist.json');
  Map<String, dynamic> jsonMap = json.decode(jsonString);
  return (jsonMap['doctors'] as List)
      .map((e) => Doctorlist.fromJson(e))
      .toList();
}

///DRAOPDOWN FOR DOCTORS////
class CustomdropdownDoctor extends StatefulWidget {
  final List<Doctorlist> doctors;
  final Doctorlist? selectedDoctor;
  final Function(Doctorlist) onSelected;

  const CustomdropdownDoctor({
    super.key,
    required this.doctors,
    required this.onSelected,
    this.selectedDoctor,
  });

  @override
  State<CustomdropdownDoctor> createState() => _CustomdropdownState();
}
class _CustomdropdownState extends State<CustomdropdownDoctor> {
  Doctorlist? selected;

  @override
  void initState() {
    super.initState();
    selected = widget.selectedDoctor;
  }
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Doctorlist>(
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal:12 , vertical: 12),
      ),
      isExpanded: true,
      hint: const Text("Please select Doctor",style: TextStyle(fontSize: KfontLg),),
      value: selected,
      items: widget.doctors.map((doctor) {
        return DropdownMenuItem<Doctorlist>(
          value: doctor,
          child: Text(doctor.doctorname),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selected = value;
        });
        if (value != null) {
          widget.onSelected(value);
        }
      },
    );
  }
}


  ////For the Date//
class CustomDateField extends StatelessWidget {
  final DateTime? selectedDate;
  final VoidCallback onTap;

  const CustomDateField({
    super.key,
    required this.selectedDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color:Kdark),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today),
            const SizedBox(width: 8),
            Text(
              selectedDate != null
                  ? "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}"
                  : "Select Date",
              style: TextStyle(
                color: selectedDate != null ? Kdark :Ktext, fontSize: KfontLg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class Slotlist {
  static List<String> SlotOptions() {
    List<String>appointSlot = [
      "10:00 am-11:00 am",
      "11:00 am-11:30am",
      "11:30 am-12:00pm",
      "12:30pm-01:00pm",
      "02:00pm-02:30pm",
      "03:00pm-03:30pm",
      "03:30pm-04:00pm",
    ];
    return appointSlot;
  }
}

//////FOR THE SLOT DROPDOWN///
class CustomSlotField extends StatelessWidget {
  final List<String> slots;
  final String? selectedSlot;
  final Function(String) onSelected;

  const CustomSlotField({
    super.key,
    required this.slots,
    required this.selectedSlot,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color: Kdark)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
          isExpanded: true,
          hint: const Text("Select Slot",style: TextStyle(fontSize: KfontLg),),
          value: selectedSlot,
          items: slots.map((slot) => DropdownMenuItem<String>
             (value: slot,child: Text(slot),),).toList(),
          onChanged:(String? changedValue) {
              if (changedValue != null) {
                  onSelected(changedValue);
                }}
        )
      ],
    );
  }
}

/////APPOINTMENT MODES/////
const String MODE_CALL="Call";
const String MODE_WALKIN="Walk-In";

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
              selectedMode == MODE_CALL ? KdoctorHeaderBlue: Colors.grey[400],
              foregroundColor:
              selectedMode == MODE_CALL ? Kdark : Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {onSelected(MODE_CALL);},
            child: const Text("Call"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor:
              selectedMode == MODE_WALKIN ? KdoctorHeaderBlue : Colors.grey[400],
              foregroundColor: selectedMode == MODE_WALKIN ? Kblack: Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),),
            ),
            onPressed: () {onSelected(MODE_WALKIN);},
            child: const Text("Walk-In"),
          ),
        ),
      ],
    );
  }
}

///for the Weight Field///
class WeightField extends StatelessWidget {
  final TextEditingController Wcontroller;

  const WeightField({
    super.key,
    required this.Wcontroller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          controller: Wcontroller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Kdark),borderRadius: BorderRadius.circular(8)),
            hintText: weightHint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: EdgeInsets.symmetric(horizontal: 8,vertical: 11)
          ),

        ),
      ),
    );
  }
}

/////FOR BLOOD PRESSURE///
class BloodPField extends StatelessWidget {
  final TextEditingController systolicControl;
  final TextEditingController diastolicControl;

  const BloodPField({
    super.key,
    required this.systolicControl,
    required this.diastolicControl});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
      child: Row(
        children: [
         SizedBox(width: 50,
          child: TextField(
            controller: systolicControl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Kdark),borderRadius: BorderRadius.circular(8)),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                contentPadding: EdgeInsets.symmetric(horizontal: 8,vertical: 11)
            ),
          ),),
           const SizedBox(width: 10,),
          Text("/",style: TextStyle(fontSize: Kh1,fontWeight: FontWeight.bold),),
          const SizedBox(width: 4,),
           SizedBox(width: 50,
          child: TextField(
            controller: diastolicControl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Kdark),borderRadius: BorderRadius.circular(8)),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                contentPadding: EdgeInsets.symmetric(horizontal: 8,vertical: 11)
            ),
          ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(width:40,child:Text("mmhg",
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: KfontSm,fontFamily: 'Jost'),) ,),
          )

        ],
      ),
    );
  }
}



