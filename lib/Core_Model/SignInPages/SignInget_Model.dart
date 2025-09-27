////RECEIVEING DATA FROM JSON///

///jSON RESPONSE TO DART///
 class SignInResponse{
  final bool status;
  final String?token;
  final String message;

  SignInResponse({
    required this.status,
    this.token,
    required this.message});

  factory SignInResponse.fromJson(Map<String,dynamic>json){
    return SignInResponse(
        status: json['Status']?? false,
        token: json['token'],
        message: json['message']);
  }
  }
