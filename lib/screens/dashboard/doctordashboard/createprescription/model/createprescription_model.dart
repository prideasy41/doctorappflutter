class SectionAppointmentList {
  final String date;
  final List<ResAppointmentsList> datalist;
  final bool? isEditing;

  SectionAppointmentList({required this.date, required this.datalist, this.isEditing = false});

  factory SectionAppointmentList.fromJson(Map<String, dynamic> json) {
    return SectionAppointmentList(
      date: json["Date"] ?? "",
      datalist: (json["Datalist"] as List)
          .map((e) => ResAppointmentsList.fromJson(e))
          .toList(),
    );
  }
}


class ResAppointmentsList {
  final int appointmentId;
  final String appointmentDate;
  final String appointmentType;
  final int doctorId;
  final int patientId;
  final int visitorId;
  final String remarks;
  final String appointmentStatus;
  final String bp;
  final int weight;
  final int packageId;
  final String packagename;
  final int noOfDays;
  final int consultingFees;
  final int createdBy;
  final String createdOn;
  final int modifiedBy;
  final String modifiedOn;
  final String reasonForCancel;
  final String patientVisitor;
  final String loginName;
  final String slot;
  final String mode;
  final String patientName;
  final String visitorName;
  final String doctorName;
  final int dataType;

  ResAppointmentsList({
    required this.appointmentId,
    required this.appointmentDate,
    required this.appointmentType,
    required this.doctorId,
    required this.patientId,
    required this.visitorId,
    required this.remarks,
    required this.appointmentStatus,
    required this.bp,
    required this.weight,
    required this.packageId,
    required this.packagename,
    required this.noOfDays,
    required this.consultingFees,
    required this.createdBy,
    required this.createdOn,
    required this.modifiedBy,
    required this.modifiedOn,
    required this.reasonForCancel,
    required this.patientVisitor,
    required this.loginName,
    required this.slot,
    required this.mode,
    required this.patientName,
    required this.visitorName,
    required this.doctorName,
    required this.dataType,
  });

  factory ResAppointmentsList.fromJson(Map<String, dynamic> json) {
    return ResAppointmentsList(
      appointmentId: json["Appointmentid"],
      appointmentDate: json["Appointmentdate"] ?? "",
      appointmentType: json["Appointmenttype"] ?? "",
      doctorId: json["Doctorid"] ?? 0,
      patientId: json["Patientid"] ?? 0,
      visitorId: json["Visitorid"] ?? 0,
      remarks: json["Remarks"] ?? "",
      appointmentStatus: json["Appointment_status"] ?? "",
      bp: json["Bp"] ?? "",
      weight: json["Weight"] ?? 0,
      packageId: json["Packageid"] ?? 0,
      packagename: json["Packagename"] ?? "",
      noOfDays: json["Noofdays"] ?? 0,
      consultingFees: json["Consultingfees"] ?? 0,
      createdBy: json["Createdby"] ?? 0,
      createdOn: json["createdon"] ?? "",
      modifiedBy: json["Modifiedby"] ?? 0,
      modifiedOn: json["modifiedon"] ?? "",
      reasonForCancel: json["Reasonforcancel"] ?? "",
      patientVisitor: json["Patient_visitor"] ?? "",
      loginName: json["Loginname"] ?? "",
      slot: json["Slot"] ?? "",
      mode: json["Mode"] ?? "",
      patientName: json["Patientname"] ?? "",
      visitorName: json["Visitorname"] ?? "",
      doctorName: json["Doctorname"] ?? "",
      dataType: json["Data_type"] ?? 0,
    );
  }
}