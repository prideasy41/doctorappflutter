
class Req_login {
  final String? Loginname;
  final String?Passwords;
  final String? Capcachid;
  final String? Valuesdata;

  Req_login({
    required this.Loginname,
    required this.Passwords,
    required this.Capcachid,
    required this.Valuesdata,
  });

  Map<String, dynamic> toJson() {
    return {
      'Loginname': Loginname,
      'passwords': Passwords,
      'Capcachid': Capcachid,
      'Valuesdata': Valuesdata,
    };
  }
}


