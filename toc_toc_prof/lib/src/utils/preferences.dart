import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static final Preferences _preferences = Preferences._internal();

  late SharedPreferences _sharedPreferences;

  factory Preferences (){
    return _preferences;
  }

  initPrefs() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  bool get tourShowed => _sharedPreferences.getBool("tourShowed")??false;

  Preferences._internal();


}