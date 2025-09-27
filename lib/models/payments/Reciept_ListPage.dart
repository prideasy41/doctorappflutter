import 'dart:convert';
import 'package:eazydoctor/models/payments/model_PaymentList.dart';
import 'package:eazydoctor/screens/reciept/ui/reciept.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grouped_list/grouped_list.dart';
import '../../appquanty/constSize.dart';
import '../../appquanty/constantcolor.dart';
import '../../screens/home/ui/home.dart';
class RecieptListpage extends StatefulWidget {
  const RecieptListpage({super.key});

  @override
  State<RecieptListpage> createState() => _RecieptListpageState();
}

class _RecieptListpageState extends State<RecieptListpage> {
  List<PaymentList>paymentList=[];

  @override
  void initState(){
    super.initState();
    loadPaymentList();
  }
  Future<void>loadPaymentList()async{
    final String pay_res= await rootBundle.loadString('assets/jsonFiles/payment_list.json');
    print("Loaded List:$pay_res");
    final pay_data=json.decode(pay_res);
    paymentList=(pay_data['paymentList']as List).
    map((item)=>PaymentList.fromJson(item)).toList();

    print("Payment Loaded:${paymentList.length}");
    for(var item in paymentList){
      print("Name:${item.name},Date:'${item.date}'");
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Kwhite,
    appBar: AppBar(title: Text(" Payment List",
      style: TextStyle(fontSize: Kh4,fontFamily: 'Jost',
          fontWeight: FontWeight.bold),),
      backgroundColor: KdoctorHeaderBlue,
      centerTitle: true,),
    bottomNavigationBar: BottomNavigationBar(
      backgroundColor: KdarkText,
      selectedItemColor: KdoctorHeaderBlue,
      elevation: 1,
      currentIndex: 2,
      onTap: (value){
        if(value==0){
          // Navigator.push(context, MaterialPageRoute(builder: (context)=>Homepage()));
        }
        else if(value==1){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Recieptpage()));
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_filled, size: 30,color: Ktitle,),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.wallet, size: 30,color: Ktitle,),
          label: 'Payment',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.list, size: 30),
          label: 'List',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history, size: 30,color: Ktitle,),
          label: 'History',
        ),
      ],
    ),
    body:paymentList.isEmpty?Center(child: CircularProgressIndicator(),)
        :GroupedListView<PaymentList,String>
      (elements:paymentList,
        groupBy: (element)=>element.date.trim(),
    groupSeparatorBuilder: (String date)=>Container(
      width: double.infinity,
      color: Kinput,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 16),
        child: Text(date,
          style:TextStyle(fontWeight: FontWeight.bold,
        fontSize: Kh6,fontFamily: 'Jost',
              color: Kblack),),
      ),
    ),
      itemBuilder: (context,PaymentList items)=>PaymentCard(items),
      itemComparator: (item1,item2)=>item1.name.compareTo(item2.name),
      order: GroupedListOrder.ASC,
      //useStickyGroupSeparators: true,
      //floatingHeader: true,
    ),
    );
  }
}

Widget PaymentCard(PaymentList items){
  return Card(
    color: Kwhite,
    elevation: 0,
    margin: const EdgeInsets.symmetric(horizontal: 8,vertical: 4),
    child: Padding(
        padding: EdgeInsets.all(8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(items.name,
          style: TextStyle(fontWeight: FontWeight.bold,fontFamily: 'Jost',fontSize: KfontLg),),
       const SizedBox(height: 2,),
        Row(
          children: [
            Text("Amount :${items.amt}",
              style: TextStyle(fontFamily: 'Jost',fontSize: KfontLg),),
            SizedBox(width: 100,),
            Text("Mode:${items.modeofPay}",style: TextStyle(fontFamily: 'Jost',fontSize: KfontLg),)
          ],
        ),
        Text("Description: ${items.desc}",style: TextStyle(fontFamily: 'Jost',fontSize: KfontLg),)
      ],
    ),),
  );
}