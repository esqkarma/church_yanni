import 'package:church_user/features/authentication/data/datasource/authentication_datasource.dart';
import 'package:church_user/features/authentication/data/models/login_response_model.dart';

class AuthenticationRepository {
  final AuthenticationDatasource authenticationDatasource;
  AuthenticationRepository(this.authenticationDatasource);

  Future<LoginResponseModel> login(Map<String,dynamic> data) async{
    final response = await authenticationDatasource.login(data);
    return LoginResponseModel.fromJson(response);
  }
}