import 'package:exe201/screens/register_screen.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';

import '../../utils/app_styles.dart';
import '../others/custom_snackbar.dart';

class WelcomeWidget extends StatelessWidget {
  const WelcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(30), topLeft: Radius.circular(30)),
            color: Styles.bgColor),
        child: Padding(
            padding: EdgeInsets.all(35),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.topLeft,
                  child: Image.asset(
                    "assets/images/wecare_36.png",
                    fit: BoxFit.cover,
                    height: size.height * 0.08,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Chào mừng bạn đến với We",
                        style:
                            Styles.heading1.copyWith(color: Styles.text2Color),
                      ),
                      TextSpan(
                        text: "care",
                        style:
                            Styles.heading1.copyWith(color: Styles.text3Color),
                      ),
                    ],
                  ),
                ),
                Gap(size.height * 0.02),
                Text("Thấu hiểu sức khỏe và cùng bạn thiết kế thực đơn",
                    style: Styles.heading2.copyWith(fontSize: 14)),
                Gap(size.height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Styles.cardColor),
                      child: IconButton(
                        onPressed: () {
                          showCustomTopSnackbar(
                              title: 'Wecare báo cáo!',
                              content:
                                  'Tính năng hiện đang phát triển và vẫn chưa ra mắt');
                        },
                        icon: SvgPicture.asset("assets/icons/logo_facebook.svg",
                            width: size.width * 0.12),
                      ),
                    ),
                    Gap(size.width * 0.03),
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Styles.cardColor),
                      child: IconButton(
                        onPressed: () {
                          showCustomTopSnackbar(
                              title: 'Wecare báo cáo!',
                              content:
                                  'Tính năng hiện đang phát triển và vẫn chưa ra mắt');
                        },
                        icon: SvgPicture.asset("assets/icons/logo_google.svg",
                            width: size.width * 0.12),
                      ),
                    ),
                    Gap(size.width * 0.03),
                    Flexible(
                        child: LayoutBuilder(builder: (context, constraints) {
                      return Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Styles.cardColor),
                          child: Padding(
                              padding: EdgeInsets.all(size.width * 0.05),
                              child: InkWell(
                                  onTap: () => Get.off(RegisterScreen()),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("Bắt đầu",
                                          style: Styles.heading1.copyWith(
                                              fontSize: 16,
                                              color: Styles.text3Color)),
                                      Gap(constraints.minWidth),
                                      Icon(
                                        Icons.arrow_forward_ios,
                                        color: Styles.text3Color,
                                      )
                                    ],
                                  ))));
                    }))
                  ],
                ),
                Gap(size.height * 0.02),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Bạn đã có tài khoản?",
                          style: Styles.normal2.copyWith(fontSize: 14)),
                      TextButton(
                          onPressed: () => Get.offNamed('/login'),
                          child: Text(
                            " Đăng nhập",
                            style: Styles.heading3
                                .copyWith(color: Styles.text2Color),
                          ))
                    ],
                  ),
                )
              ],
            )));
  }

  Widget _buildWelcomeBackground(Size size) {
    return Container(
        child: Column(
      children: [],
    ));
  }
}
