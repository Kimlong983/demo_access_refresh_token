import 'package:demo_access_refresh_toeken_app/models/login/LoginRequest.dart';
import 'package:demo_access_refresh_toeken_app/models/login/LoginRespone.dart';

abstract class ApiService {
  Future<LoginRespone> login({LoginRequest body});
  Future<LoginRespone> refreshToken(String token);
  Future<dynamic> getApi(String url,{String? param});
}