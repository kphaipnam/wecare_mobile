import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/models/user_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

import '../providers/register_provider.dart';
import '../utils/app_layouts.dart';
import '../utils/app_styles.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final registerProvider = Provider.of<RegisterProvider>(context);
    final size = AppLayout.getSize(context);
    final usableSize = AppLayout.getUsableHeight(context);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset:
          true, // Automatically resizes when keyboard appears
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                    height:
                        size.height * 0.02), // Replacing Spacer with SizedBox
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                      begin: 0,
                      end: registerProvider.completedFields /
                          registerProvider.totalFields),
                  duration: Duration(milliseconds: 500),
                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Styles.text3Color),
                      value: value,
                    );
                  },
                ),
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                    begin: usableSize < 700
                        ? size.height * 0.005
                        : size.height * 0.04,
                    end: usableSize < 700
                        ? size.height * 0.005
                        : size.height * 0.02,
                  ),
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeInOutBack,
                  builder: (context, value, child) {
                    return SizedBox(height: value);
                  },
                ),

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
                SizedBox(height: size.height * 0.02), // Replacing Spacer
                Text('Wecare chào bạn', style: Styles.heading2),
                SizedBox(height: 8),
                Text('Một tài khoản cá nhân để Wecare ghi nhớ bạn',
                    style: Styles.heading4),
                SizedBox(height: size.height * 0.02),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: registerProvider.nameController,
                        autofocus: true,
                        decoration: InputDecoration(
                          labelText: 'Họ và tên',
                          labelStyle: Styles.heading4,
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text2Color, width: 3)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text3Color, width: 3)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Nhập đầy đủ họ tên giúp Wecare nha!!';
                          }
                          return null;
                        },
                      ),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                          end: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                        ),
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeInOutBack,
                        builder: (context, value, child) {
                          return SizedBox(height: value);
                        },
                      ),
                      TextFormField(
                        controller: registerProvider.phoneController,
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
                          return registerProvider.validatePhone(value ?? '');
                        },
                      ),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                          end: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                        ),
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeInOutBack,
                        builder: (context, value, child) {
                          return SizedBox(height: value);
                        },
                      ),
                      TextFormField(
                        controller: registerProvider.emailController,
                        autofocus: true,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          labelStyle: Styles.heading4,
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text2Color, width: 3)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text3Color, width: 3)),
                        ),
                        validator: (value) {
                          return registerProvider.validateEmail(value ?? '');
                        },
                      ),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                          end: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                        ),
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeInOutBack,
                        builder: (context, value, child) {
                          return SizedBox(height: value);
                        },
                      ),
                      TextFormField(
                        controller: registerProvider.userNameController,
                        autofocus: true,
                        decoration: InputDecoration(
                          labelText: 'Tên đăng nhập',
                          labelStyle: Styles.heading4,
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text2Color, width: 3)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text3Color, width: 3)),
                        ),
                        validator: (value) {
                          return registerProvider.validateUsername(value ?? '');
                        },
                      ),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                          end: usableSize < 700
                              ? size.height * 0.005
                              : size.height * 0.04,
                        ),
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeInOutBack,
                        builder: (context, value, child) {
                          return SizedBox(height: value);
                        },
                      ),
                      TextFormField(
                        controller: registerProvider.passwordController,
                        obscureText: _obscureText,
                        autofocus: true,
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
                            },
                          ),
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text2Color, width: 3)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Styles.text3Color, width: 3)),
                        ),
                        validator: (value) {
                          return registerProvider.validatePassword(value ?? '');
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02), // Replacing Spacer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Get.offNamed('/login');
                      },
                      child: Text(
                        "Đăng nhập",
                        style: Styles.heading2,
                      ),
                    ),
                    GetBuilder<UserController>(builder: (userController) {
                      return userController.isLoading == true
                          ? CircularProgressIndicator(
                              color: Styles.text3Color,
                            )
                          : InkWell(
                              onTap: () async {
                                String username = registerProvider.userNameController.text;
                                String password = registerProvider.passwordController.text;
                                String fullName = registerProvider.nameController.text;
                                String phone = registerProvider.phoneController.text;
                                String email = registerProvider.emailController.text;
                                if (_formKey.currentState!.validate()) {

                                  final registerModel = UserModel(
                                      username: username,
                                      password: password,
                                      fullName: fullName,
                                      phone: phone,
                                    email: email,
                                  );
                                  registerModel.toString();
                                  await Get.find<UserController>()
                                      .register(data: registerModel);
                                }
                              },
                              child: SvgPicture.asset(
                                  "assets/icons/Group 36263.svg"),
                            );
                    })
                  ],
                ),
                SizedBox(height: size.height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Get.offNamed('/');
                      },
                      child: Text('Đổi phương thức đăng ký',
                          style: Styles.heading4),
                    ),
                    TextButton(
                      onPressed: () {
                        // Quên mật khẩu
                      },
                      child: Text('', style: Styles.heading4),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
