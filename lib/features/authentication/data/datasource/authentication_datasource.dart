import 'package:church_user/core/const/api_endpoints.dart';
import 'package:church_user/core/network/api_client.dart';

class AuthenticationDatasource {
  final ApiClient apiClient;
  AuthenticationDatasource(this.apiClient);

  Future<Map<String,dynamic>> login(Map<String,dynamic> data)async{
    final response = await apiClient.post(ApiEndpoints.login, data);
    return response.data;
  }
}
