import 'package:church_user/features/authentication/data/models/login_model.dart';

class AuthenticationState {}

final class AuthenticationInitial extends AuthenticationState {}
final class AuthenticationLoading extends AuthenticationState {}
final class AuthenticationLoaded extends AuthenticationState {
  final LoginModel loginModel;
  AuthenticationLoaded(this.loginModel);
}
final class AuthenticationError extends AuthenticationState {}
final class AuthenticationNetworkError extends AuthenticationState {}
final class AuthenticationServerError extends AuthenticationState {}
