import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_styles.dart';

void showCustomTopSnackbar({
  required String title,
  required String content,
}) {
  Get.showSnackbar(
    GetSnackBar(
      titleText: Text(
        title,
        style: TextStyle(
          color: Styles.textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      messageText: Text(
        content,
        style: TextStyle(color: Styles.textColor),
      ),
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.only(top: 20, left: 10, right: 10),
      backgroundColor: Styles.bgColor,
      borderRadius: 10,
      duration: Duration(seconds: 2),
      icon: Container(
        margin: EdgeInsets.only(left: 8, right: 8),
        child: Image.asset(
          'assets/images/wecare_512.png',
          width: 70,
          height: 70,
        ),
      ),
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          spreadRadius: 2,
          blurRadius: 8,
          offset: Offset(0, 4), // Shadow position (x, y)
        ),
      ],
    ),
  );
}
