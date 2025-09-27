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
