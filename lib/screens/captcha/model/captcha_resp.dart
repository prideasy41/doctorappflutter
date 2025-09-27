
class Resp_Captcha {
  final String captchid;
  final String image;

  Resp_Captcha({required this.captchid, required this.image});

  factory Resp_Captcha.fromJson(Map<String, dynamic> json) {
    return Resp_Captcha(captchid: json['captchid'], image: json['image']);
  }
}
