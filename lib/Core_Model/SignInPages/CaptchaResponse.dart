class CaptchaResponse{
  final String captchid;
  final String image;


  CaptchaResponse({
    required this.captchid,
    required this.image,
  });


  factory CaptchaResponse.fromJson(Map<String,dynamic>json){
    return CaptchaResponse(
        captchid:json['captchid'],
        image:json['image'],
    );
  }
}