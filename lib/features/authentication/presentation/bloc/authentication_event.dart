class AuthenticationEvent {}
class AuthenticationLoginEvent extends AuthenticationEvent {
  final Map<String,dynamic> data = {};
}
class AuthenticationRegisterEvent extends AuthenticationEvent {
    final Map<String,dynamic> data = {};
}
