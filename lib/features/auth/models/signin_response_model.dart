class SignInResponseModel {
  String? accessToken;
  String? expiresAtUtc;
  String? refreshToken;

  SignInResponseModel({this.accessToken, this.expiresAtUtc, this.refreshToken});

  SignInResponseModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['accessToken'];
    expiresAtUtc = json['expiresAtUtc'];
    refreshToken = json['refreshToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accessToken'] = accessToken;
    data['expiresAtUtc'] = expiresAtUtc;
    data['refreshToken'] = refreshToken;
    return data;
  }
}
