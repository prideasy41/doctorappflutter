
//Responsedoctor
class Res_Doctor {
  final int userid;
  final String loginname;
  final String passwords;
  final String fullname;
  final String mobileno;
  final String emailid;
  final String passwordlastupdatedon;
  final int isactive;
  final int deptid;
  final int centreid;
  final String usertype;
  final int createdby;
  final String createdon;
  final int modifiedby;
  final String modifiedon;
  final double consultingfees;
  final String accessToken;
  final String refreshToken;

  Res_Doctor({
    required this.userid,
    required this.loginname,
    required this.passwords,
    required this.fullname,
    required this.mobileno,
    required this.emailid,
    required this.passwordlastupdatedon,
    required this.isactive,
    required this.deptid,
    required this.centreid,
    required this.usertype,
    required this.createdby,
    required this.createdon,
    required this.modifiedby,
    required this.modifiedon,
    required this.consultingfees,
    required this.accessToken,
    required this.refreshToken,
  });

  /// 🔹 From JSON
  factory Res_Doctor.fromJson(Map<String, dynamic> json) {
    return Res_Doctor(
      userid: json['Userid'] ?? 0,
      loginname: json['Loginname'] ?? '',
      passwords: json['Passwords'] ?? '',
      fullname: json['Fullname'] ?? '',
      mobileno: json['Mobileno'] ?? '',
      emailid: json['Emailid'] ?? '',
      passwordlastupdatedon: json['Passwordlastupdatedon'] ?? '',
      isactive: json['Isactive'] ?? 0,
      deptid: json['Deptid'] ?? 0,
      centreid: json['Centreid'] ?? 0,
      usertype: json['Usertype'] ?? '',
      createdby: json['Createdby'] ?? 0,
      createdon: json['Createdon'] ?? '',
      modifiedby: json['Modifiedby'] ?? 0,
      modifiedon: json['Modifiedon'] ?? '',
      consultingfees: (json['Consultingfees'] is int)
          ? (json['Consultingfees'] as int).toDouble()
          : (json['Consultingfees'] ?? 0.0).toDouble(),
      accessToken: json['AccessToken'] ?? '',
      refreshToken: json['RefreshToken'] ?? '',
    );
  }

  /// 🔹 To JSON
  Map<String, dynamic> toJson() {
    return {
      'Userid': userid,
      'Loginname': loginname,
      'Passwords': passwords,
      'Fullname': fullname,
      'Mobileno': mobileno,
      'Emailid': emailid,
      'Passwordlastupdatedon': passwordlastupdatedon,
      'Isactive': isactive,
      'Deptid': deptid,
      'Centreid': centreid,
      'Usertype': usertype,
      'Createdby': createdby,
      'Createdon': createdon,
      'Modifiedby': modifiedby,
      'Modifiedon': modifiedon,
      'Consultingfees': consultingfees,
      'AccessToken': accessToken,
      'RefreshToken': refreshToken,
    };
  }
}

//Responseslot
class Res_Slot {
  final String displayValue;
  final double fromTimeTwentyFour;
  final int timeId;
  final double toTimeTwentyFour;

  Res_Slot({
    required this.displayValue,
    required this.fromTimeTwentyFour,
    required this.timeId,
    required this.toTimeTwentyFour,
  });

  factory Res_Slot.fromJson(Map<String, dynamic> json) {
    return Res_Slot(
      displayValue: json['Display_value'] ?? '',
      fromTimeTwentyFour: json['Fromtime_twentyfour'] ?? 0,
      timeId: json['Timeid'] ?? 0,
      toTimeTwentyFour: json['Totime_twentyfour'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Display_value': displayValue,
      'Fromtime_twentyfour': fromTimeTwentyFour,
      'Timeid': timeId,
      'Totime_twentyfour': toTimeTwentyFour,
    };
  }
}


//Responsepatient
class Res_Patient {
  final int patientId;
  final String patientName;
  final String address;
  final String gender;
  final String contactNo;
  final String emailId;
  final dynamic dob; // can be String, int, or DateTime
  final String photo;
  final int age;
  final int doctorId;
  final String remark;
  final int relationId;
  final int secondaryContactNo;
  final int isActive;
  final String referenceBy;
  final String referenceName;
  final String searchBy;
  final double balanceAmount;
  final int createdBy;
  final int modifiedBy;
  final String modifiedOn;
  final int userId;

  Res_Patient({
    required this.patientId,
    required this.patientName,
    required this.address,
    required this.gender,
    required this.contactNo,
    required this.emailId,
    required this.dob,
    required this.photo,
    required this.age,
    required this.doctorId,
    required this.remark,
    required this.relationId,
    required this.secondaryContactNo,
    required this.isActive,
    required this.referenceBy,
    required this.referenceName,
    required this.searchBy,
    required this.balanceAmount,
    required this.createdBy,
    required this.modifiedBy,
    required this.modifiedOn,
    required this.userId,
  });

  /// Factory method to create object from JSON
  factory Res_Patient.fromJson(Map<String, dynamic> json) {
    return Res_Patient(
      patientId: json['Patientid'] ?? 0,
      patientName: json['Patientname'] ?? '',
      address: json['Address'] ?? '',
      gender: json['Gender'] ?? '',
      contactNo: json['Contactno'] ?? '',
      emailId: json['Emailid'] ?? '',
      dob: json['Dob'], // keep dynamic (could be string/number/date)
      photo: json['Photo'] ?? '',
      age: json['Age'] ?? 0,
      doctorId: json['Doctorid'] ?? 0,
      remark: json['Remark'] ?? '',
      relationId: json['Relationid'] ?? 0,
      secondaryContactNo: json['Secondarycontactno'] ?? 0,
      isActive: json['Isactive'] ?? 0,
      referenceBy: json['Referenceby'] ?? '',
      referenceName: json['Referencename'] ?? '',
      searchBy: json['Searchby'] ?? '',
      balanceAmount: (json['Balanceamount'] ?? 0).toDouble(),
      createdBy: json['Createdby'] ?? 0,
      modifiedBy: json['Modifiedby'] ?? 0,
      modifiedOn: json['Modifiedon'] ?? '',
      userId: json['Userid'] ?? 0,
    );
  }

  /// Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      "Patientid": patientId,
      "Patientname": patientName,
      "Address": address,
      "Gender": gender,
      "Contactno": contactNo,
      "Emailid": emailId,
      "Dob": dob,
      "Photo": photo,
      "Age": age,
      "Doctorid": doctorId,
      "Remark": remark,
      "Relationid": relationId,
      "Secondarycontactno": secondaryContactNo,
      "Isactive": isActive,
      "Referenceby": referenceBy,
      "Referencename": referenceName,
      "Searchby": searchBy,
      "Balanceamount": balanceAmount,
      "Createdby": createdBy,
      "Modifiedby": modifiedBy,
      "Modifiedon": modifiedOn,
      "Userid": userId,
    };
  }
}
