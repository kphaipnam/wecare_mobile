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
    print(phoneController.value);
    if (validatePhone(phoneController.text) == null &&
        phoneController.text.isNotEmpty) {
      _completedFields++;
    }
    if (validatePassword(passwordController.text) == null &&
        passwordController.text.isNotEmpty) {
      _completedFields++;
    }
    print(_completedFields);
    notifyListeners();
  }

  String? validatePhone(String value) {
    if (value.isEmpty) {
      return 'Đừng quên nhập số điện thoại nữa!';
    }
    if (!RegExp(
            r'^(?:\+84|0)(?:3[2-9]|5[6|8|9]|7[0-6-9]|8[1-5]|9[0-9])[0-9]{7}$')
        .hasMatch(value)) {
      return 'Hình như số điện thoại bị thiếu gì rồi!';
    }
    return null;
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
