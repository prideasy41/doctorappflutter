
class Resp_login {
  final int userid;
  final String AccessToken;
  final String RefreshToken;
  final String Usertype;

  Resp_login({required this.userid, required this.AccessToken , required this.RefreshToken, required this.Usertype});

  factory Resp_login.fromJson(Map<String, dynamic> json) {
    return Resp_login(
      userid: json['userid'] ?? 0,
      AccessToken: json['AccessToken'] ?? '',
      RefreshToken: json['RefreshToken'] ?? '',
      Usertype: json['Usertype'] ?? '',
    );
  }
}