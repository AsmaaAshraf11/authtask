// core/shared_preferences/app_prefs.dart
import 'package:shared_preferences/shared_preferences.dart';

const String isUserLoggedKey = "isUserLoggedKey";
const String authTokenKey = "authTokenKey";
const String onBoardingScreenViewed = "onBoardingScreenViewed";

class AppPreferences {
  final SharedPreferences _sharedPreferences;

  AppPreferences(this._sharedPreferences);

  // set login
  Future<void> setIsLogged() async {
    _sharedPreferences.setBool(isUserLoggedKey, true);
  }

  // is login
  bool isLogged()  {
    bool? isLog = _sharedPreferences.getBool(isUserLoggedKey);
    return isLog ?? false;
  }

  // logout
  Future<void> logout() async {
    _sharedPreferences.remove(isUserLoggedKey);
    _sharedPreferences.remove(authTokenKey);
  }

  // set Auth Token
  Future<void> setAuthToken(String token) async {
    _sharedPreferences.setString(authTokenKey, token);
  }

  // get Auth Token
  Future<String> getAuthToken() async {
    String? token = _sharedPreferences.getString(authTokenKey);
    return token ?? '';
  }

  // see on boarding
  void setOnBoardingScreenViewed()  {
    _sharedPreferences.setBool(onBoardingScreenViewed, true);
  }

  // get on boarding
  bool isOnBoardingScreenViewed()  {
    return _sharedPreferences.getBool(onBoardingScreenViewed) ?? false;
  }
}
