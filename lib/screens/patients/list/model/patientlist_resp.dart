class Resp_patientlist {

  final int Patientid;
  final String Patientname;
  final String Address;
  final String Gender;
  final String Contactno;
  final String Emailid;
  final String Dob;
  final int Age;
  final String Remark;
  final int Relationid;
  final String Secondarycontactno;
  final int Isactive;
  final String Referencetype;
  final String Referencename;
  final int Balanceamount;
  final int Createdby;
  final String Createdon;
  final int Modifiedby;
  final String Modifiedon;
  final String Searchby;
  final String Patient_uuid;


  Resp_patientlist({
    required this.Patientid,
    required this.Patientname,
    required this.Address,
    required this.Gender,
    required this.Dob,
    required this.Patient_uuid,
    required this.Createdon,
    required this.Contactno,
    required this.Emailid,
    required this.Age,
    required this.Remark,
    required this.Relationid,
    required this.Secondarycontactno,
    required this.Isactive,
    required this.Referencename,
    required this.Searchby,
    required this.Balanceamount,
    required this.Createdby,
    required this.Modifiedby,
    required this.Modifiedon,
    required this.Referencetype,
  });

  factory Resp_patientlist.fromJson(Map<String, dynamic> json) {
    return Resp_patientlist(

      Patientid: json['Patientid'] ?? 0,
      Patientname: json['Patientname'] ?? '',
      Address: json['Address'] ?? '',
      Gender: json['Gender'] ?? '',
      Contactno: json['Contactno'] ?? '',
      Emailid: json['Emailid'] ?? '',

      Age: json['Age'] ?? 0,
      Dob: json['Dob'] ?? '',
      Createdon: json['Createdon'] ?? '',
      Patient_uuid: json['Patient_uuid'] ?? '',

      Referencetype: json['Referencetype'] ?? '',

      Remark: json['Remark'] ?? '',
      Relationid: json['Relationid'] ?? 0,
      Secondarycontactno: json['Secondarycontactno'] ?? 0,
      Isactive: json['Isactive'] ?? 0,
      Referencename: json['Referencename'] ?? '',
      Searchby: json['Searchby'] ?? '',
      Balanceamount: json['Balanceamount'] ?? 0,
      Createdby: json['Createdby'] ?? 0,
      Modifiedby: json['Modifiedby'] ?? 0,
      Modifiedon: json['Modifiedon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() { // Good to have for sending data
    return {

      'Patientid': Patientid,
      'Patientname':Patientname,
      'Address': Address,
      'Gender':Gender,
      'Contactno': Contactno,
      'Emailid': Emailid,
      'Age': Age,
      'Remark':Remark,
      'Relationid': Relationid,
      'Secondarycontactno':Secondarycontactno,
      'Isactive':Isactive,
      'Referencename': Referencename,
      'Searchby': Searchby,
      'Balanceamount': Balanceamount,
      'Createdby': Createdby,
      'Modifiedby': Modifiedby,
      'Modifiedon': Modifiedon,
    };
  }
}
