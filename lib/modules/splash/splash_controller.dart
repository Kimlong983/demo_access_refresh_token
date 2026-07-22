import 'package:demo_access_refresh_toeken_app/data/local/token_storage_local.dart';
import 'package:demo_access_refresh_toeken_app/modules/home/home_view.dart';
import 'package:demo_access_refresh_toeken_app/modules/login/login_view.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  var isLoading=false.obs;

  @override
  void onInit() {
    _checkToken();
    super.onInit();
  }

  _checkToken() async{
    isLoading.value=true;
    await Future.delayed(Duration(seconds:3));
    if(TokenStorageLocal.getAccessToken().isNotEmpty){
      Get.offAll(HomeView());
    }else{
      Get.offAll(LoginView());
    }
    isLoading.value=false;
  }
}