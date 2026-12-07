import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio = Dio();

Future<Response> get(String endpoint) async{
  final response = await dio.get(endpoint);
  return response;
}
Future<Response> post(String endpoint,Map<String,dynamic>data) async{
  final response = await dio.post(endpoint,data: data);
  return response;
}

}