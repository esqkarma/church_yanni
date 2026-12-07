class LoginModel {
  final String access;
  final String refresh;
  final String userId;
  final String username;
  LoginModel({required this.access, required this.refresh, required this.userId, required this.username});
  factory LoginModel.fromJson(Map<String,dynamic> json){
    return LoginModel(access: json['access'], refresh: json['refresh'], userId: json['userId'], username: json['username']);
  }
}