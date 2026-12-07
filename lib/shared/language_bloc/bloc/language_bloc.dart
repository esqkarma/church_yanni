import 'package:church_user/core/services/user_preference_services/language_preferences.dart';
import 'package:church_user/shared/language_bloc/bloc/language_event.dart';
import 'package:church_user/shared/language_bloc/bloc/language_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';




class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc() : super(LanguageState(locale: Locale('en'))) {
    on<CheckSavedLanguageEvent>(checkSavedLanguage);
    on<ChangeLanguageEvent>(changeLanguage);
  }
  Future<void> checkSavedLanguage(CheckSavedLanguageEvent event,Emitter<LanguageState> emit) async{
  
    try{
      final LanguagePreferences languagePreferences = LanguagePreferences();
      final  String lPref = await languagePreferences.getLanguagePreferences()??"";
     
      if(lPref.isNotEmpty)
      {
        emit(LanguageState(locale: Locale(lPref)));
      }else{emit(LanguageState(locale: Locale('en')));}
    }catch(e){
      print(e.toString());
    }

  }

  Future<void> changeLanguage(ChangeLanguageEvent event,Emitter<LanguageState> emit) async{
   
    
   emit(LanguageState(locale:state.locale.toString() =='en'? Locale('ml'):Locale('en')));
  
    final LanguagePreferences languagePreferences = LanguagePreferences();
    languagePreferences.setLanguagePreferences(event.languageCode);
  }
}
