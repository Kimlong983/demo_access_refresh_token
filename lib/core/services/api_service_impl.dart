import 'dart:convert';

import 'package:demo_access_refresh_toeken_app/constants/constant_uri.dart';
import 'package:demo_access_refresh_toeken_app/core/services/api_service.dart';
import 'package:demo_access_refresh_toeken_app/data/local/token_storage_local.dart';
import 'package:demo_access_refresh_toeken_app/models/login/LoginRequest.dart';
import 'package:demo_access_refresh_toeken_app/models/login/LoginRespone.dart';
import 'package:demo_access_refresh_toeken_app/models/login/RefreshTokenRequest.dart';
import 'package:demo_access_refresh_toeken_app/modules/login/login_view.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as httpClient;

class ApiServiceImpl extends ApiService {
  var headers = {"Content-Type": "application/json"};

  @override
  Future<LoginRespone> login({LoginRequest? body}) async {
    var url = Uri.parse(ConstantUri.login);
    var response = await httpClient.post(
      url,
      body: jsonEncode(body!.toJson()),
      headers: headers,
    );
    if (response.statusCode == 200) {
      var loginRespone = LoginRespone.fromJson(jsonDecode(response.body));
      return loginRespone;
    }
    return LoginRespone();
  }

  @override
  Future<LoginRespone> refreshToken(String token) async {
    var url = Uri.parse(ConstantUri.refreshToken);
    var refreshTokenBody = new RefreshTokenRequest(refreshToken: token);
    var response = await httpClient.post(
      url,
      body: jsonEncode(refreshTokenBody.toJson()),
      headers: headers,
    );
    if (response.statusCode == 200) {
      var loginRespone = LoginRespone.fromJson(jsonDecode(response.body));
      return loginRespone;
    }
    return LoginRespone();
  }

  @override
  Future<dynamic> getApi(String url,{String? param}) async {
    dynamic responeBody;
    headers["Authorization"] = "Bearer ${TokenStorageLocal.getAccessToken()}";
    var respone = await httpClient.get(
        Uri.parse(url),
        headers: headers
    );
    if (respone.statusCode == 200) {
      responeBody = respone.body;
    } else if (respone.statusCode == 401) {
      var refreshRespone = await refreshToken(
          TokenStorageLocal.getRefreshToken());
      if (refreshRespone.accessToken == null) {
        Get.offAll(LoginView());
        return;
      } else {
        responeBody = await getApiRetry(url, param: param);
      }
      return responeBody;
    }
  }
  dynamic getApiRetry(String url, {String? param}) async {
    headers["Authorization"] = "Bearer ${TokenStorageLocal.getAccessToken()}";
    var respone = await httpClient.get(
        Uri.parse(url),
        headers: headers
    );
    return respone.body;
  }
}
