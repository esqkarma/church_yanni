import 'package:church_user/features/authentication/data/models/login_model.dart';

class LoginResponseModel {
  final bool status;
  final LoginModel loginModel;
  LoginResponseModel({required this.status, required this.loginModel});
  factory LoginResponseModel.fromJson(Map<String,dynamic> json){
    return LoginResponseModel(status: json['status']==true, loginModel: json['data']);
  }
}