import 'package:eazydoctor/appquanty/constSize.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:eazydoctor/models/Home/model_home.dart';
import 'package:eazydoctor/screens/prescription/prescriptiontab/ui/prescriptiontab.dart';

import 'package:flutter/material.dart';

import '../../patients/patienttab/ui/patienttab.dart';
import '../../patients/registration/ui/Registration.dart';
import '../../appointment/ui/createappointment.dart';
import '../../prescription/createprescription/ui/createprescription.dart';
import '../../package/ui/package.dart';
import '../../reciept/ui/reciept.dart';
import '../../exercise/ui/exercise.dart';


class Homepage extends StatefulWidget {

  final String data;
  const Homepage({Key? key, required this.data}) : super(key: key);
  // const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  final GlobalKey<ScaffoldState>_scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        key:_scaffoldKey,
        drawer: CustomDrawer(),
        backgroundColor: Kwhite,
        appBar: AppBar(
          title: Text("EazyDoctor",
            style: TextStyle(color: Kblack,fontSize:Kh6),),
          backgroundColor: Kwhite,
          centerTitle: true,
          leading: IconButton(
              onPressed: (){
                _scaffoldKey.currentState?.openDrawer();
              },
              icon: Icon(Icons.more_vert)),
        ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            /////for the logo
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "Received data: ${widget.data}",
                  style: const TextStyle(fontSize: 20),
                ),
                SizedBox(width: 30),
                //////for the title text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(homepagedata.titleText, style: const TextStyle(color:Klabel, fontSize: KfontSm,fontFamily: 'Marcellus',
                        fontWeight: FontWeight.bold,),
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(homepagedata.title1, style: TextStyle(color: homepagedata.title1Color, fontSize:Kh4,fontFamily: 'Marcellus',
                            fontWeight: FontWeight.bold,
                          ),
                          ),
                          SizedBox(width: 4),
                          Text(homepagedata.title2, style: TextStyle(color: homepagedata.title2Color, fontSize: Kh4,fontFamily: 'Marcellus',
                            fontWeight: FontWeight.bold,),),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: dashboardtiles.map((item) {
                  return GestureDetector(
                    onTap: (){
                      if(item.tileName=="Registration"){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Patienttabpage()));
                      }
                      else if(item.tileName=="Appointment"){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Appointmentpage()));
                      }
                      else if(item.tileName=="Prescription"){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Prescriptiontabpage()));
                      }
                      else if(item.tileName=="Share Prescription"){
                        //Navigator.push(context, MaterialPageRoute(builder: (context)=>SharePrescriptionlist()));
                      }
                      else if(item.tileName=="Convert Package"){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Packagepage()));
                      }
                      else if(item.tileName=="Receipt"){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Recieptpage()));
                      }
                      else if(item.tileName=="Exercise"){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Exercisepage()));
                      }
                      else if(item.tileName=="Collection reports"){
                        //Navigator.push(context, MaterialPageRoute(builder: (context)=>CollectionReportpage()));
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(color: KdarkText,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(color: KprimaryLight,
                                spreadRadius: 2,blurRadius: 2,offset: Offset(0, 3))
                          ]
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(item.tileName,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: KfontSm,
                                  fontFamily:'Jost',fontStyle: FontStyle.italic
                              ),
                            ),
                          ),
                          Expanded(child: Image.asset(item.tileImage, height: 20,fit:BoxFit.contain,)),
                          const SizedBox(height:2),],),),
                  );}).toList(),
              ),
            ),
          ),
        ],
      ),
    );
    // TODO: implement build
    throw UnimplementedError();
  }

}