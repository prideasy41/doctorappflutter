import 'package:eazydoctor/appquanty/constSize.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:eazydoctor/screens/login/ui/Signinpage.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Datahome{
  final String headerImage;
  final String titleText;
  final String title1;
  final String title2;
  final Color  title1Color;
  final Color  title2Color;


  Datahome({
    required this.title1Color,
    required this.title2Color,
    required this.title1,
    required this.title2,
    required this.titleText,
    required this.headerImage,
  });
}
final homepagedata=Datahome(
    headerImage:'assets/images/logo.png',
    titleText: 'GET READY TO BE ACTIVE AGAIN',
   title1: 'OM',
   title2: 'PHYSIOTHERAPY',
  title1Color: Kinfo,
  title2Color: Kdanger,
);

class DashBoardtiles {
  final String tileName;
  final String tileImage;

  DashBoardtiles({
    required this.tileName,
    required this.tileImage});
}
final List<DashBoardtiles>dashboardtiles=[
  DashBoardtiles(tileName: "Registration", tileImage:'assets/images/newptch.png'),
  DashBoardtiles(tileName: "Appointment", tileImage: 'assets/images/Appointment.png'),
  DashBoardtiles(tileName: "Prescription", tileImage: 'assets/images/prescriptn.png'),
  DashBoardtiles(tileName: "Share Prescription", tileImage: 'assets/images/share_prescript.png'),
  DashBoardtiles(tileName: "Convert Package", tileImage: 'assets/images/newpackage.png'),
  DashBoardtiles(tileName: "Receipt", tileImage: 'assets/images/payment-removebg-preview.png'),
  DashBoardtiles(tileName: "Exercise", tileImage: 'assets/images/newexerc.png'),
  DashBoardtiles(tileName: "Therapy", tileImage: 'assets/images/therapy.png'),
  DashBoardtiles(tileName: "Collection reports", tileImage: 'assets/images/outstanding.png')
];



class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  int Userid=0;
  String token='';
  String Loginname='';
  String Usertype='';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadUsers();
  }
  Future<void> loadUsers()async{
    final prefs= await SharedPreferences.getInstance();

    setState(() {
      Loginname= prefs.getString('Loginname')??'';
      Userid= prefs.getInt('Userid')??0;
      Usertype=prefs.getString('Usertype')??'';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor:Kwhite ,
      child: ListView(
        padding: EdgeInsets.all(8.0),
        children: [
          DrawerHeader(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      child: Text("User Info",
                        style: TextStyle(
                            color:Kblack,fontSize:20,fontWeight: FontWeight.bold),),
                    ),
                  ),
                  const SizedBox(height: 10,),
                  Text("UserId: $Userid",
                    style: TextStyle(color:Kblack,fontSize: KfontLg),),
                  Text("Login Name:$Loginname",
                    style: TextStyle(color:Kblack,fontSize: KfontLg),),
                  Text("User Type: $Usertype",
                    style: TextStyle(color: Kblack,fontSize: KfontLg),),
                ],
              )),
          ListTile(
            leading: Icon(Icons.logout,color: Kdanger,),
            title: Text('Logout'),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginUI()));
            },
          )
        ],
      ),
    );
  }
}
