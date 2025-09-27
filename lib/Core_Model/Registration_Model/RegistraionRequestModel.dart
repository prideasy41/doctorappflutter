
class RegistrationRequest {
  final String patientName;
  final String address;
  final String gender;
  final String contactNo;
  final String emailId;
  final String dob;
  final String secondaryContactNo;
  final int userId;
  final String referenceType;
  final String referenceName;
  final String? file;

  RegistrationRequest({
    required this.patientName,
    required this.address,
    required this.gender,
    required this.contactNo,
    required this.emailId,
    required this.dob,
    required this.secondaryContactNo,
    required this.userId,
    required this.referenceType,///doctor or other
    required this.referenceName,
    this.file,///for images
  });

  Map<String, dynamic> toJson() {
    return {
      "patientname": patientName,
      "address": address,
      "gender": gender,
      "contactno": contactNo,
      "emailid": emailId,
      "dob": dob,
      "secondarycontactno": secondaryContactNo,
      "userid": userId,
      "referencetype": referenceType,
      "referencename": referenceName,
      "file": file ?? '', // Optional
    };
  }
}
