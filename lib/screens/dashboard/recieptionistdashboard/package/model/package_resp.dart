class Resp_searchdescription {

  final int Id;
  final String Description;
  final bool? isEditing;

  Resp_searchdescription({
    required this.Id,
    required this.Description,
    this.isEditing = false
  });

  factory Resp_searchdescription.fromJson(Map<String, dynamic> json) {
    return Resp_searchdescription(

      Id: json['Id'] ?? 0,
      Description: json['Description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() { // Good to have for sending data
    return {
      'Id': Id,
      'Description':Description,
    };
  }
}

class Resp_co {

  final String Description;

  Resp_co({

    required this.Description,
  });

  factory Resp_co.fromJson(Map<String, dynamic> json) {
    return Resp_co(

      Description: json['Description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() { // Good to have for sending data
    return {
      'Description':Description,
    };
  }
}

class Resp_SelectedPackageData {
  final int packageId;
  final String packageName;
  final int noOfDays;
  final double perDayCost;
  final int freeDays;
  final double amount;
  final int createdBy;
  final String createdOn;
  final int modifiedBy;
  final String modifiedOn;

  Resp_SelectedPackageData({
    required this.packageId,
    required this.packageName,
    required this.noOfDays,
    required this.perDayCost,
    required this.freeDays,
    required this.amount,
    required this.createdBy,
    required this.createdOn,
    required this.modifiedBy,
    required this.modifiedOn,
  });

  /// ✅ Convert JSON to Dart object
  factory Resp_SelectedPackageData.fromJson(Map<String, dynamic> json) {
    return Resp_SelectedPackageData(
      packageId: json['Packageid'] ?? 0,
      packageName: json['Packagename'] ?? '',
      noOfDays: json['Noofdays'] ?? 0,
      perDayCost: (json['Perdaycost'] ?? 0).toDouble(),
      freeDays: json['Freedays'] ?? 0,
      amount: (json['Amount'] ?? 0).toDouble(),
      createdBy: json['Createdby'] ?? 0,
      createdOn: json['Createdon'] ?? '',
      modifiedBy: json['Modifiedby'] ?? 0,
      modifiedOn: json['Modifiedon'] ?? '',
    );
  }

  /// ✅ Convert Dart object to JSON
  Map<String, dynamic> toJson() {
    return {
      'Packageid': packageId,
      'Packagename': packageName,
      'Noofdays': noOfDays,
      'Perdaycost': perDayCost,
      'Freedays': freeDays,
      'Amount': amount,
      'Createdby': createdBy,
      'Createdon': createdOn,
      'Modifiedby': modifiedBy,
      'Modifiedon': modifiedOn,
    };
  }
}

