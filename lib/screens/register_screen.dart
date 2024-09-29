import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../utils/app_styles.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  int _completedFields = 0;
  final int _totalFields = 3;

  void _onFieldChanged() {
    setState(() {
      _completedFields = 0;
      if (_nameController.text.isNotEmpty) {
        _completedFields++;
      }
      String? phoneError = _validatePhone(_phoneController.text);
      if (phoneError == null && _phoneController.text.isNotEmpty) {
        _completedFields++;
      }
      String? passwordError = _validatePassword(_passwordController.text);
      if (passwordError == null && _passwordController.text.isNotEmpty) {
        _completedFields++;
      }
    });
  }

  String? _validatePhone(String value) {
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

  String? _validatePassword(String value) {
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

  void initState() {
    super.initState();
    _nameController.addListener(() => _onFieldChanged());
    _phoneController.addListener(() => _onFieldChanged());
    _passwordController.addListener(() => _onFieldChanged());
  }

  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    final usableSize = AppLayout.getUsableHeight(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Spacer(
                flex: 1,
              ),

              TweenAnimationBuilder<double>(
                tween: Tween<double>(
                    begin: 0, end: _completedFields / _totalFields),
                duration: Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return LinearProgressIndicator(
                    // backgroundColor: Styles.text2Color,
                    borderRadius: BorderRadius.all(Radius.circsular(20)),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Styles.text3Color),
                    value: value,
                  );
                },
              ),

              usableSize< 700
                  ? Gap(size.height * 0.005)
                  : Gap(size.height * 0.02),
              Divider(
                height: 2,
                color: Colors.grey,
              ),
              Container(
                alignment: Alignment.topLeft,
                child: Image.asset(
                  "assets/images/wecare_36.png",
                  fit: BoxFit.cover,
                  height: size.height * 0.08,
                ),
              ),
              Spacer(
                flex: 1,
              ),
              Text('Wecare chào bạn', style: Styles.heading2),
              SizedBox(height: 8),
              Text('Một tài khoản cá nhân để Wecare ghi nhớ bạn',
                  style: Styles.heading4),
              Spacer(),
              Form(
                  key: _formKey,
                  child: Column(children: [
                    TextFormField(
                      controller: _nameController,
                      autofocus: true,
                      decoration: InputDecoration(
                        labelText: 'Họ và tên',
                        labelStyle: Styles.heading4,
                        enabledBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Styles.text2Color, width: 3)),
                        focusedBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Styles.text3Color, width: 3)),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nhập đầy đủ họ tên giúp Wecare nha!!';
                        }
                        return null;
                      },
                    ),
                    usableSize< 700
                        ? Gap(size.height * 0.005)
                        : Gap(size.height * 0.05),
                    TextFormField(
                        controller: _phoneController,
                        autofocus: true,
                        decoration: InputDecoration(
                          labelText: 'Số điện thoại',
                          labelStyle: Styles.heading4,
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text2Color, width: 3)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text3Color, width: 3)),
                        ),
                        validator: (value) {
                          return _validatePhone(value ?? '');
                        }),
                    usableSize< 700
                        ? Gap(size.height * 0.005)
                        : Gap(size.height * 0.05),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      autofocus: true,
                      decoration: InputDecoration(
                        labelText: 'Mật khẩu',
                        labelStyle: Styles.heading4,
                        enabledBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Styles.text2Color, width: 3)),
                        focusedBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Styles.text3Color, width: 3)),
                      ),
                      validator: (value) {
                        return _validatePassword(value ?? '');
                      },
                    ),
                  ])),
              // Gap(size.height * 0.01),
              Spacer(flex: 1),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                TextButton(
                  onPressed: () {
                    Get.offNamed('/login');
                  },
                  child: Text(
                    "Đăng nhập",
                    style: Styles.heading2,
                  ),
                ),
                InkWell(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        Get.snackbar("...", "....",
                            snackPosition: SnackPosition.TOP);
                      }
                    },
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.elliptical(45, 45),
                        topRight: Radius.circular(15),
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15)),
                    child: SvgPicture.asset("assets/icons/Group 36263.svg")),
              ]),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Get.offNamed('/');
                    },
                    child:
                        Text('Đổi phương thức đăng ký', style: Styles.heading4),
                  ),
                  TextButton(
                    onPressed: () {
                      // Quên mật khẩu
                    },
                    child: Text('', style: Styles.heading4),
                  ),
                ],
              ),
              Spacer(),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
