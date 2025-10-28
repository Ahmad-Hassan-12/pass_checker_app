import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:pass_checker_app/home_controller.dart';
import 'package:pass_checker_app/splash_screen.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GetMaterialApp(
        onInit: () {
          Get.put(
            HomeController(),
          );
        },
        title: "Password Checker",
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
