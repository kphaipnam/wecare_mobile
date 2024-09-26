import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../utils/app_styles.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  int _completedFields = 0;
  final int _totalFields = 2;

  void _onFieldChanged() {
    setState(() {
      _completedFields = 0;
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
    if (!RegExp(r'^(?:\+84|0)(?:3[2-9]|5[6|8|9]|7[0-6-9]|8[1-5]|9[0-9])[0-9]{7}$').hasMatch(value)) {
      return 'Hình như số điện thoại bị thiếu gì rồi!';
    }
    return null;
  }

  String? _validatePassword(String value) {
    if (value.isEmpty) {
      return 'Nhớ nhập mật khẩu nha!';
    }
    return null;
  }



  void initState() {
    super.initState();
    _phoneController.addListener(() => _onFieldChanged());
    _passwordController.addListener(() => _onFieldChanged());
  }

  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Spacer(),
              TweenAnimationBuilder<double>(
                tween: Tween<double>(
                    begin: 0, end: _completedFields / _totalFields),
                duration: Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return LinearProgressIndicator(
                    // backgroundColor: Styles.text2Color,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Styles.text3Color),
                    value: value,
                  );
                },
              ),
              Container(
                alignment: Alignment.topLeft,
                child: Image.asset(
                  "assets/images/wecare_36.png",
                  fit: BoxFit.cover,
                  height: size.height * 0.08,
                ),
              ),
              Spacer(),
              Text('Wecare chào bạn', style: Styles.heading2),
              SizedBox(height: 8),
              Text('Hoàn thành việc đăng nhập để bắt đầu',
                  style: Styles.heading4),
              Gap(size.height * 0.01),
              Spacer(),
              Form(
                  key: _formKey,
                  child: Column(children: [
                    TextFormField(
                      controller: _phoneController,
                      autofocus: true,
                      keyboardType: TextInputType.phone,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.allow(
                            RegExp(r'^[0-9+]+$')
                        )
                      ],
                      decoration: InputDecoration(
                        labelText: 'Số điện thoại',
                        labelStyle: Styles.heading4,
                        enabledBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Styles.text2Color, width: 3)),
                        focusedBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Styles.text3Color, width: 3)),
                      ),
                      validator: (value) {
                        return _validatePhone(value ?? '');
                      },
                    ),
                    Gap(size.height * 0.05),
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
              Gap(size.height * 0.01),
              Spacer(),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                TextButton(
                  onPressed: () { Get.offNamed('/register');},
                  child: Text(
                    "Đăng ký",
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

              // ElevatedButton(
              //   onPressed: () {
              //     // Xử lý đăng ký
              //   },
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       Text('Đăng ký'),
              //       SizedBox(width: 8),
              //       Icon(Icons.arrow_forward),
              //     ],
              //   ),
              // ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Get.offNamed('/');
                    },
                    child: Text('Đổi phương thức đăng nhập',
                        style: Styles.heading4),
                  ),
                  TextButton(
                    onPressed: () {
                      // Quên mật khẩu
                    },
                    child: Text('Quên mật khẩu', style: Styles.heading4),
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
