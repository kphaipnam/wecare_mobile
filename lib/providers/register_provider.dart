import 'package:flutter/material.dart';

class RegisterProvider with ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  int _completedFields = 0;
  final int _totalFields = 3;

  int get completedFields => _completedFields;
  int get totalFields => _totalFields;
  RegisterProvider() {
    nameController.addListener(_onFieldChanged);
    phoneController.addListener(_onFieldChanged);
    passwordController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() {
    _completedFields = 0;
    if (nameController.text.isNotEmpty) {
      _completedFields++;
    }
    if (validatePhone(phoneController.text) == null &&
        phoneController.text.isNotEmpty) {
      _completedFields++;
    }
    if (validatePassword(passwordController.text) == null &&
        passwordController.text.isNotEmpty) {
      _completedFields++;
    }
    notifyListeners();
  }

  String? validatePhone(String value) {
    if (value.isEmpty) {
      return 'Đừng quên nhập số điện thoai nữa!';
    }
    if (!RegExp(
            r'^(?:\+84|0)(?:3[2-9]|5[6|8|9]|7[0-6-9]|8[1-5]|9[0-9])[0-9]{7}$')
        .hasMatch(value)) {
      return 'Hình như số điện thoại bị thiếu gì rồi!';
    }
    return null;
  }

  String? validatePassword(String value) {
    if (value.isEmpty) {
      return 'Nhớ nhập mật khẩu nha!';
    }
    if (!RegExp(
            r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,}$')
        .hasMatch(value)) {
      return 'Mật khẩu phải giống như thế này:\n'
          '- Độ dài tối thiểu: Ít nhất 8 ký tự.\n'
          '- Ít nhất một ký tự chữ hoa, chữ thường và chữ số.\n';
    }
    return null;
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
