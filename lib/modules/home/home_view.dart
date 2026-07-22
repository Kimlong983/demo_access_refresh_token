import 'package:demo_access_refresh_toeken_app/data/local/token_storage_local.dart';
import 'package:demo_access_refresh_toeken_app/modules/home/home_controller.dart';
import 'package:demo_access_refresh_toeken_app/modules/login/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller=Get.put(HomeController());
    return Obx((){
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.cyan,
          title: Text("Home"),
          actions: [
            IconButton(onPressed: (){
              TokenStorageLocal.removeToken();
              Get.offAll(LoginView());
            },icon: Icon(Icons.logout_rounded),
            ),
          ],
        ),
        body: controller.loading.value ? CircularProgressIndicator(
          color: Colors.cyan,
        ):Container(),
      );
    });
  }
}
