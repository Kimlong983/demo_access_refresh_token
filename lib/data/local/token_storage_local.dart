import 'package:get_storage/get_storage.dart';

class TokenStorageLocal {
  static final storage=GetStorage();
  static final String _accessToken="ACCESS_TOKEN";
  static final String _refreshToken="REFRESH_TOKEN";


  static setAccessToken(String token){
    storage.write(_accessToken, token);
  }
  static setRefreshToken(String token){
    storage.write(_refreshToken, token);
  }
  static String getAccessToken(){
    return storage.read(_accessToken) ?? "";
  }
  static String getRefreshToken(){
    return storage.read(_refreshToken) ?? "";
  }
  static void removeToken(){
    storage.remove(_refreshToken);
    storage.remove(_accessToken);
  }
}