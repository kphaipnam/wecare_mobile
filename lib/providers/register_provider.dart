import 'package:flutter/material.dart';

class RegisterProvider with ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  int _completedFields = 0;
  final int _totalFields = 5;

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
    if (validateUsername(userNameController.text) == null &&
        userNameController.text.isNotEmpty) {
      _completedFields++;
    }
    if (validateEmail(emailController.text) == null &&
        emailController.text.isNotEmpty) {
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

  String? validateEmail(String value) {
    if (value.isEmpty) {
      return 'Đừng quên nhập email nữa!';
    }
    if (!RegExp(
            r'^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$')
        .hasMatch(value)) {
      return 'Email không hợp lệ, kiểm tra lại nhé!';
    }
    return null;
  }

  String? validateUsername(String value) {
    if (value.isEmpty) {
      return 'Vui lòng nhập tên đăng nhập!';
    }
    if (!RegExp(r'^[a-zA-Z0-9]{3,20}$').hasMatch(value)) {
      return 'Tên đăng nhập phải từ 3 đến 20 ký tự và chỉ chứa chữ cái và số!';
    }
    return null;
  }

  String? validatePassword(String value) {
    if (value.isEmpty) {
      return 'Nhớ nhập mật khẩu nha!';
    }
    if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d]{8,16}$')
        .hasMatch(value)) {
      return 'Mật khẩu phải giống như thế này:\n'
          '- Mật khẩu có độ dài từ 8 - 16 ký tự.\n'
          '- Ít nhất một ký tự in hoa, kí tự thường và số.\n';
    }
    return null;
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    emailController.dispose();
    userNameController.dispose();
    super.dispose();
  }
}
