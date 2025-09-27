class PaymentList{
  String name;
  String date;
  String amt;
  String desc;
  String modeofPay;

  PaymentList({
    required this.name,
    required this.date,
    required this.amt,
    required this.desc,
    required this.modeofPay
  });

  factory PaymentList.fromJson(Map<String,dynamic>json){
    return PaymentList(
        name: json['name']??'',
        date: json['date'],
        amt: json['amount']??'',
        desc: json['description']??'',
        modeofPay:json['mode']??'' );
  }
  Map<String,dynamic>toJson(){
    return{
      'name':name,
      'date':date,
      'amount':amt,
      'description':desc,
      'mode':modeofPay,
    };
  }
}