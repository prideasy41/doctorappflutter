import 'Appointment_response.dart';

class IRes_sectionlist_recieptionistappointment {
  final String Date;
  final List<Resp_recieption_appointmentlist> Datalist;

  IRes_sectionlist_recieptionistappointment({required this.Date, required this.Datalist});

  factory IRes_sectionlist_recieptionistappointment.fromJson(Map<String, dynamic> json) {
    return IRes_sectionlist_recieptionistappointment(
      Date: json['Date'] ?? '',
      Datalist:
          (json['Datalist'] as List?)
              ?.map((item) => Resp_recieption_appointmentlist.fromJson(item))
              .toList() ??
          [],
    );
  }
}
