import 'package:eazydoctor/appquanty/constSize.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../appquanty/constantcolor.dart';
class ModelPaymentscreen extends StatelessWidget {
  final String docpay;
  final String prescribeId;
  final String appointDayPay;
  final String bpPay;
  final String weightPay;
  final String packagePay;
  final String packageAmountpay;
  final String consultingFeespay;
  final String amtPaid;
  final String outstanding;
  final String excersisecount;
  final String therapyCount;

  const ModelPaymentscreen({
    super.key,
    required this.docpay,
    required this.prescribeId,
    required this.appointDayPay,
    required this.bpPay,
    required this.weightPay,
    required this.packagePay,
    required this.packageAmountpay,
    required this.consultingFeespay,
    required this.amtPaid,
    required this.outstanding,
    required this.excersisecount,
    required this.therapyCount
  });


  @override
  Widget build(BuildContext context) {
    return Card(
      shape: OutlineInputBorder(borderSide: BorderSide(color: Ktext)),
      color: Kwhite,
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical:10),
      child:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
            children:[ Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(docpay,style: TextStyle(fontSize: KfontXs,color: Ktext,fontFamily: 'Jost'),),
                SizedBox(height: 10,width: MediaQuery.of(context).size.width,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(prescribeId,style: TextStyle(fontSize: KfontXs,color: Ktext,fontFamily: 'Jost')),
                      SizedBox(width: 30,),
                      Text(appointDayPay,style: TextStyle(fontSize: KfontXs,color: Ktext,fontFamily: 'Jost'))],),
                ),
                SizedBox(height: 10,width: MediaQuery.of(context).size.width,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(bpPay,style: TextStyle(fontSize: KfontXs,color: Ktext,fontFamily: 'Jost')),
                      SizedBox(width: 50,),
                      Text(weightPay,style: TextStyle(fontSize: KfontXs,color: Ktext,fontFamily: 'Jost')),
                      SizedBox(width: 50,),
                      Text(packagePay,style: TextStyle(fontSize: KfontXs,color: Ktext,fontFamily: 'Jost'))],),
                ),
                SizedBox(height: 30,width: MediaQuery.of(context).size.width,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1,),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(child: Text(packageAmountpay,style: TextStyle(fontSize: 11,color: Ktext,fontFamily: 'Jost'))),
                      SizedBox(width: 10,),
                      Flexible(child: Text(consultingFeespay,style: TextStyle(fontSize: 11,color: Ktext,fontFamily: 'Jost'))),
                      SizedBox(width: 10,),
                      Flexible(child: Text(amtPaid,style: TextStyle(fontSize: 11,color: Ktext,fontFamily: 'Jost'))),
                      SizedBox(width: 10,),
                      Flexible (child: Text(outstanding,style: TextStyle(fontSize: 11,color: Ktext,fontFamily: 'Jost'))
                      )],
                  ),
                ),
                SizedBox(height: 20,width: MediaQuery.of(context).size.width,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(excersisecount,style: TextStyle(fontSize:KfontXs,color: Ktext,fontFamily: 'Jost')),
                      SizedBox(width: 50,),
                      Text(therapyCount,style: TextStyle(fontSize: KfontXs,color: Ktext,fontFamily: 'Jost'))],),
                ),
              ],
            ),
            ]
        ),
      ) ,
    );
  }
}
///////MODE OF PAYMENT//////
const String DebitCard="Debit Card";
const String Cash ="Cash";
const String UPI="UPI";
const String cheque="Cheque";

class ModeofPayment extends StatelessWidget {
  final String?selectedMode;
  final Function(String)onSelect;

  const ModeofPayment({
    super.key,
    this.selectedMode,
    required this.onSelect
  });

  @override
  Widget build(BuildContext context) {
    final List<String>ModesP=[
      DebitCard,
      Cash,
      UPI,
      cheque,
    ];
    return GridView.count(
        crossAxisCount:4,
      childAspectRatio: 2.3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 11,
      shrinkWrap: true,
      children: ModesP.map((mode){
          final bool isSelected=selectedMode==mode;
          return ElevatedButton(
            onPressed: () {onSelect(mode);},
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 5,vertical: 5),
              backgroundColor: isSelected ? KdoctorHeaderBlue : Colors.grey[200],
              foregroundColor: isSelected ? Kblack : Kblack,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(mode,
              style: const TextStyle(
                color: Kblack,
                fontFamily: 'Jost',
                fontWeight: FontWeight.bold,
                fontSize: KfontXs,
              ),
            ),);
      }).toList(),
    );
  }
}

class PayTextField extends StatelessWidget {
  final String hint;
  final bool payDate;
  final VoidCallback?onTap;
  final Function(String)?onInput;
  final TextEditingController?controller;
  final TextInputType?keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String?Function(String?)?validator;

  const PayTextField({
    super.key,
    required this.hint,
    this.onInput,
    this.controller,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    required this.payDate,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5,vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height:5,),
          GestureDetector(
            onTap: payDate ? onTap : null,
            child: AbsorbPointer(
              absorbing: payDate,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Kwhite),
                  borderRadius: BorderRadius.circular(8),),
                child:
                TextFormField(
                  validator: validator,
                  controller: controller,
                  keyboardType: keyboardType,
                  inputFormatters:inputFormatters,
                  decoration: InputDecoration(
                    labelText: hint,
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    labelStyle: TextStyle(color: Kdark,fontSize: Kh6,fontWeight: FontWeight.w500),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color:Colors.white)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Kinput, width: 1),
                    ),

                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    prefixIcon: payDate
                        ? Icon(Icons.calendar_month, color: Kdark)
                        : null,),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
