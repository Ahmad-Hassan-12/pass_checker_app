import 'package:get/get.dart';
import 'dart:math';

class HomeController extends GetxController {
  static HomeController get to => Get.find();
  bool hasUppercase = false;
  bool hasLowercase = false;
  bool hasNumber = false;
  bool hasSpecial = false;
  String password = '';

  void checkPassword(String value) {
    password = value;
    hasUppercase = value.contains(RegExp(r'[A-Z]'));
    hasLowercase = value.contains(RegExp(r'[a-z]'));
    hasNumber = value.contains(RegExp(r'[0-9]'));
    hasSpecial = value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));
    update();
  }

  double calculateCrackTime() {
    if (password.isEmpty) return 0;
    int length = password.length;
    // Formula: (68 ^ length) / (10 ^ 3)
    double time = pow(68, length) / pow(10, 3);
    return time;
  }
}
