class Req_refershtoken {
  final String? refresh_token;

  Req_refershtoken({required this.refresh_token});

  Map<String, dynamic> toJson() {
    return {'refresh_token': refresh_token};
  }
}
