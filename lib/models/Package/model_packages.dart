import 'dart:convert';

import 'package:eazydoctor/appquanty/Hints.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../appquanty/constSize.dart';
import '../../appquanty/constantcolor.dart';
//////PATIENT CARD/////
class CustomCard extends StatelessWidget {
 final String doctname;
 final String Pid;
 final String AppointDate;
 final String bp;
 final String wgt;

  const CustomCard({
    super.key,
    required this.doctname,
    required this.Pid,
    required this.AppointDate,
    required this.bp,
    required this.wgt

  });

  @override
  Widget build(BuildContext context) {
    return Card (
      shape: OutlineInputBorder(borderSide: BorderSide(color: Ktext)),
      color: Kwhite,
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doctname,style: TextStyle(color: Ktext,fontFamily: 'Jost',fontSize: Kfont),),
                SizedBox(height: 10,),
                Text(Pid,style: TextStyle(color: Ktext,fontFamily: 'Jost'),),
                SizedBox(height: 10,),
                Text(bp,style: TextStyle(color: Ktext,fontFamily: 'Jost'),),
              ],
            ),
            SizedBox(width: 50,height: 100,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppointDate,style: TextStyle(color: Ktext,fontFamily: 'Jost'),),
                SizedBox(height: 10,),
                Text(wgt,style: TextStyle(color: Ktext,fontFamily: 'Jost'),)
              ],
            ),]),),);
  }
}

//////FOR THE PACKAGE DROPDOWN///////
class PacketList{
  String packetname;

  PacketList({
    required this.packetname,
});
  factory PacketList.fromJson(Map<String, dynamic> json) {
    return PacketList(
      packetname:json["name"],);}
}
Future<List<PacketList>> loadPacketsFromJson() async {
  String jsonItem = await rootBundle.loadString('assets/jsonFiles/Packages.json');
  Map<String, dynamic> jsonMap = json.decode(jsonItem);
  return (jsonMap['packages'] as List)
      .map((e) => PacketList.fromJson(e))
      .toList();
}

class PackageDropDown extends StatefulWidget {
  final List<PacketList>packages;
  final PacketList?selectedPacket;
  final Function(PacketList)onSelected;

  const PackageDropDown({
    super.key,
    required this.packages,
    this.selectedPacket,
    required this.onSelected});

  @override
  State<PackageDropDown> createState() => _PackageDropDownState();
}

class _PackageDropDownState extends State<PackageDropDown> {
  PacketList?selected;

  @override
  void initState() {
    super.initState();
    selected = widget.selectedPacket;
  }
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<PacketList> (
      isExpanded: true,
      value: selected,
      hint: const Text(packetHint,style: TextStyle(fontSize: KfontLg,color: Kblack,fontWeight: FontWeight.bold,fontFamily: 'Jost'),),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Kdark),
        ),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal:6 , vertical: 5),
      ),
        items: widget.packages.map((packet){
          return DropdownMenuItem<PacketList>(
          value:packet,
        child:Text(packet.packetname),
          );
        }).toList(),
        onChanged: (value){
          setState(() {
            selected=value;
          });
          if(value!=null){
            widget.onSelected(value);}
          },
    );
  }
}


class CustomPackage extends StatelessWidget {
 final String package_name;
  final String no_of_days;
  final String FreeDays;
 final String PerdayCost;
  final String Amomunt;

  const CustomPackage({
    super.key,
    required this.package_name,
    required this.no_of_days,
    required this.FreeDays,
    required this.PerdayCost,
    required this.Amomunt});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: OutlineInputBorder(borderSide: BorderSide(color: Ktext)),
      color: Kwhite,
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
      child:Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text(package_name,style: TextStyle(color: Kblack,fontSize: KfontLg,fontFamily: 'Jost'),),
              SizedBox(height: 10,),
              Text(no_of_days,style: TextStyle(color: Kblack,fontSize: KfontLg,fontFamily: 'Jost'),),
              SizedBox(height: 10,),
              Text(FreeDays,style: TextStyle(color: Kblack,fontSize: KfontLg,fontFamily: 'Jost'),),
              SizedBox(height: 10,),
              Text(PerdayCost,style: TextStyle(color: Kblack,fontSize: KfontLg,fontFamily: 'Jost'),),
              SizedBox(height: 10,),
              Text(Amomunt,style: TextStyle(color: Kblack,fontSize: KfontLg,fontFamily: 'Jost'),),
            ],
            ),
          ],
        ),
      ),
    );
  }
}



