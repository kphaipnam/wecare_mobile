import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/app_styles.dart';

void showCustomTopSnackbar({
  required String title,
  required String content,
}) {
  Get.snackbar(
    title,
    content,
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.only(top: 20, left: 10, right: 10),
    backgroundColor: Styles.bgColor, // Tùy chỉnh màu nền
    colorText: Styles.textColor, // Tùy chỉnh màu chữ
    borderRadius: 10,
    duration: Duration(seconds: 3),
    shouldIconPulse: true,
    icon: Container(
      margin: EdgeInsets.only(left: 8, right: 8), // Chỉnh margin cho icon
      child: Image.asset(
        'assets/images/wecare_512.png',
        width: 50,
        height: 50,
      ),
    ),
  );
}
