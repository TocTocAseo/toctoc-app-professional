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

  clearPrefs()async{
    await _sharedPreferences.clear();
  }

  bool get tourShowed => _sharedPreferences.getBool("tourShowed")??false;
  set tourShowed( bool value ) {
    _sharedPreferences.setBool("tourShowed", value);
  }

  bool get tourShowedNotification => _sharedPreferences.getBool("tourShowedNotification")??false;
  set tourShowedNotification( bool value ) {
    _sharedPreferences.setBool("tourShowedNotification", value);
  }

  Preferences._internal();

 String get tokenAuth=> _sharedPreferences.getString('token') ?? '0';

  set tokenAuth( String value ) {
    _sharedPreferences.setString('token', value);
  }

   String get tokenPush => _sharedPreferences.getString('tokenPush') ?? '';

  set tokenPush( String value ) {
    _sharedPreferences.setString('tokenPush', value);
  }

 String get tokenApp  => _sharedPreferences.getString('tokenApp') ?? '';

  set tokenApp( String value ) {
    _sharedPreferences.setString('tokenApp', value);
  }

  /*Data user*/
  String get dataUser {
    return _sharedPreferences.getString('dataUser') ?? "0";
  }
  set dataUser(String value) {
    _sharedPreferences.setString('dataUser', value);
  }

}