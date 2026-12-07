import 'package:bloc/bloc.dart';
import 'package:church_user/features/authentication/data/repository/authentication_repository.dart';
import 'package:church_user/features/authentication/presentation/bloc/authentication_event.dart';
import 'package:church_user/features/authentication/presentation/bloc/authentication_state.dart';


class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationRepository authenticationRepository;
  AuthenticationBloc(this.authenticationRepository) : super(AuthenticationInitial()) {
    on<AuthenticationLoginEvent>(login);
  }
  Future<void> login(AuthenticationLoginEvent event,Emitter<AuthenticationState> emit) async{
    emit(AuthenticationLoading());
    try{
      final response = await authenticationRepository.login(event.data);
      emit(response.status?AuthenticationLoaded(response.loginModel):AuthenticationError());
    }catch(e){
      emit(AuthenticationError());
    }

  }
}
