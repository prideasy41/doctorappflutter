
class Resp_recieption_appointmentlist {

  final int Appointmentid;
  final String Appointmentstart;
  final String Appointmentend;
  final String Appointmenttype;
  final int Doctorid;
  final String Doctorname;
  final String Mode;
  final int Patientid;
  final int Visitorid;
  final String Remarks;
  final String Appointment_status;
  final String Bp;
  final int  Weight;
  final int Groupid;
  final int Consultingfees;
  final int Createdby;
  final String Createdon;
  final int Modifiedby;
  final String Modifiedon;
  final String Patientname;
  final String Visitorname;
  final String Reasonforcancel;
  final String Patient_visitor;
  final String status;

  Resp_recieption_appointmentlist({
    required this.Appointmentid,
    required this.Appointmentstart,
    required this.Appointmentend,
    required this.Appointmenttype,
    required this.Doctorid,
    required this.Doctorname,
    required this.Mode,
    required this.Patientid,
    required this.Visitorid,
    required this.Remarks,
    required this.Appointment_status,
    required this.Bp,
    required this.Weight,
    required this.Groupid,
    required this.Consultingfees,
    required this.Createdby,
    required this.Createdon,
    required this.Modifiedby,
    required this.Modifiedon,
    required this.Patientname,
    required this.Visitorname,
    required this.Reasonforcancel,
    required this.Patient_visitor,
    required this.status
  });

  factory Resp_recieption_appointmentlist.fromJson(Map<String, dynamic> json){
    return Resp_recieption_appointmentlist(
      Appointmentid: json['Appointmentid'] ?? 0,
      Appointmentstart: json['Appointmentstart'] ?? '',
      Appointmentend: json['Appointmentend'] ?? '',
      Appointmenttype: json['Appointmenttype']??'',
      Doctorid: json['Doctorid'] ?? 0,
      Doctorname: json['Doctorname'] ?? '',
      Mode: json['Mode'] ?? '',
      Patientid:json['Patientid']??0,
      Visitorid: json['Visitorid'] ?? 0,
      Remarks: json['Remarks'] ?? '',
      Appointment_status: json['Appointment_status'] ?? '',
      Bp: json['Bp'] ?? '',
      Weight: json['Weight'] ?? '',
      Groupid: json['Groupid'] ?? 0,
      Consultingfees: json['Consultingfees'] ?? 0,
      Createdby: json['Createdby'] ?? 0,
      Createdon: json['Createdon'] ?? '',
      Modifiedby: json['Modifiedby'] ?? 0,
      Modifiedon: json['Modifiedon'] ?? '',
      Patientname: json['Patientname'] ?? '',
      Visitorname: json['Visitorname'] ?? '',
      Reasonforcancel: json['Reasonforcancel'] ?? '',
      Patient_visitor: json['Patient_visitor'] ?? '',
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Appointmentid': Appointmentid,
      'Appointmentstart': Appointmentstart,
      'Appointmentend': Appointmentend,
      'Doctorid': Doctorid,
      'Doctorname': Doctorname,
      'Mode': Mode,
      'Patientid': Patientid,
      'Visitorid': Visitorid,
      'Remarks': Remarks,
      'Appointment_status': Appointment_status,
      'Bp': Bp,
      'Weight': Weight,
      'Groupid': Groupid,
      'Consultingfees': Consultingfees,
      'Createdby': Createdby,
      'Createdon': Createdon,
      'Modifiedby': Modifiedby,
      'Modifiedon': Modifiedon,
      'Patientname': Patientname,
      'Visitorname': Visitorname,
      'Reasonforcancel': Reasonforcancel,
      'Patient_visitor': Patient_visitor,
      'status': status
    };
  }
  }
