import 'dart:convert';

import 'package:demo_access_refresh_toeken_app/constants/constant_uri.dart';
import 'package:demo_access_refresh_toeken_app/core/services/api_service.dart';
import 'package:demo_access_refresh_toeken_app/models/login/LoginRequest.dart';
import 'package:demo_access_refresh_toeken_app/models/login/LoginRespone.dart';
import 'package:http/http.dart' as httpClient;

class ApiServiceImpl extends ApiService {
  @override
  Future<LoginRespone> login({LoginRequest? body}) async {
    var url = Uri.parse(constantUri.login);
    var response = await httpClient.post(
      url,
      body: jsonEncode(body!.toJson()),
    );
    if (response.statusCode == 200) {
      var loginRespone = LoginRespone.fromJson(jsonDecode(response.body));
      return loginRespone;
    }
    return LoginRespone();
  }
}
