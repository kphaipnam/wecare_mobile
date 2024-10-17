import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  int _completedFields = 0;
  int _totalFields = 2;
  int get totalFields => _totalFields;
  int get completedFields => _completedFields;
  LoginProvider() {
    phoneController.addListener(onFieldChanged);
    passwordController.addListener(onFieldChanged);
  }
  void onFieldChanged() {
    _completedFields = 0;
    // print(phoneController.value);
    if (validateUsernameOrEmail(phoneController.text) == null &&
        phoneController.text.isNotEmpty) {
      _completedFields++;
    }
    if (validatePassword(passwordController.text) == null &&
        passwordController.text.isNotEmpty) {
      _completedFields++;
    }
    // print(_completedFields);
    notifyListeners();
  }

  String? validateUsernameOrEmail(String value) {
    if (value.isEmpty) {
      return 'Đừng quên nhập tên người dùng hoặc email!';
    }

    final emailRegExp = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegExp.hasMatch(value)) {
      final usernameRegExp = RegExp(r'^[a-zA-Z0-9._-]{3,}$');
      if (!usernameRegExp.hasMatch(value)) {
        return 'Tên người dùng hoặc email không hợp lệ!';
      }
    }

    return null; // Không có lỗi
  }

  String? validatePassword(String value) {
    if (value.length < 8) {
      return 'Mật khẩu không ít hơn 8 kí tự đâu bạn ơiii';
    }
    if (value.isEmpty) {
      return 'Nhớ nhập mật khẩu nha!';
    }
    return null;
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
