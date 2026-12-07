import 'package:shared_preferences/shared_preferences.dart';

class LanguagePreferences {
  Future<SharedPreferences> initSharedPreferences() async{
    final preferences = await SharedPreferences.getInstance();
    return preferences;
  }

  Future<void> setLanguagePreferences(String locale) async{
    print("checking saved lang");
    final pref = await initSharedPreferences();
    pref.setString("savedLang", locale.toString());
  }
    Future<String?> getLanguagePreferences() async{
    final pref = await initSharedPreferences();
    return pref.getString("savedLang")??'';
  }

}
