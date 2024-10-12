import 'package:exe201/providers/login_provider.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

import '../controllers/user_controller.dart';
import '../models/login_model.dart';
import '../providers/user_provider.dart';
import '../utils/app_styles.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscureText = true;

  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    final usableSize = AppLayout.getUsableHeight(context);
    final smallSize = AppLayout.isSmallScreen(context);
    final loginProvider = Provider.of<LoginProvider>(context);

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
              Consumer<LoginProvider>(builder: (context, loginProvider, child) {
                return TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                      begin: 0,
                      end: loginProvider.completedFields /
                          loginProvider.totalFields),
                  duration: Duration(milliseconds: 500),
                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      // backgroundColor: Styles.text2Color,
                      minHeight: 8,
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Styles.text3Color),
                      value: value,
                    );
                  },
                );
              }),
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
                  child: Consumer<LoginProvider>(
                      builder: (context, loginProvider, child) {
                    return Column(children: [
                      TextFormField(
                        controller: loginProvider.phoneController,
                        autofocus: false,
                        keyboardType: TextInputType.emailAddress,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9._%+-@]'),
                          )
                        ],
                        decoration: InputDecoration(
                          labelText: 'Email hoặc tên người dùng',
                          labelStyle: Styles.heading4,
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text2Color, width: 3)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text3Color, width: 3)),
                        ),
                        validator: (value) {
                          return loginProvider
                              .validateUsernameOrEmail(value ?? '');
                        },
                      ),
                      usableSize < 700
                          ? Gap(size.height * 0.01)
                          : Gap(size.height * 0.05),
                      TextFormField(
                        controller: loginProvider.passwordController,
                        obscureText: _obscureText,
                        autofocus: false,
                        decoration: InputDecoration(
                          labelText: 'Mật khẩu',
                          labelStyle: Styles.heading4,
                          suffixIcon: IconButton(
                              icon: Icon(
                                _obscureText
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureText = !_obscureText;
                                });
                              }),
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text2Color, width: 3)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text3Color, width: 3)),
                        ),
                        validator: (value) {
                          return loginProvider.validatePassword(value ?? '');
                        },
                      ),
                    ]);
                  })),
              Gap(size.height * 0.01),
              Spacer(),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                TextButton(
                  onPressed: () {
                    Get.offNamed('/register');
                  },
                  child: Text(
                    "Đăng ký",
                    style: Styles.heading2,
                  ),
                ),
                GetBuilder<UserController>(builder: (controller) {
                  return InkWell(
                      onTap: () async {
                        final UserController userController =
                            Get.find<UserController>();
                        if (_formKey.currentState!.validate()) {
                          LoginModel loginModel = LoginModel(
                            usernameOrEmail: loginProvider.phoneController.text,
                            password: loginProvider.passwordController.text,
                          );
                          await userController.login(data: loginModel);
                        }
                      },
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.elliptical(45, 45),
                          topRight: Radius.circular(15),
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15)),
                      child: controller.isLoading
                          ? CircularProgressIndicator()
                          : SvgPicture.asset("assets/icons/Group 36263.svg"));
                })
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
                        style: smallSize
                            ? Styles.heading4
                            : Styles.heading4.copyWith(fontSize: 14)),
                  ),
                  TextButton(
                    onPressed: () {
                      // Quên mật khẩu
                    },
                    child: Text('Quên mật khẩu',
                        style: smallSize
                            ? Styles.heading4
                            : Styles.heading4.copyWith(fontSize: 14)),
                  ),
                ],
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
