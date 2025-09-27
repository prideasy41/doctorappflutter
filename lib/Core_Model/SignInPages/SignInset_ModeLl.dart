////// SENDING THE USER DATA////
////USER INPUT => jSON
class SignInRequest {
  final String loginname;
  final String?passwords;
  final String? capcachid;
  final String? valuesdata;

  SignInRequest({
    required this.loginname,
    required this.passwords,
    required this.capcachid,
    required this.valuesdata,
  });

  Map<String, dynamic> toJson() {
    return {
      'Loginname': loginname,
      'Passwords': passwords,
      'Capcachid': capcachid,
      'Valuesdata': valuesdata,
    };
  }
}


