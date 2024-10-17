import 'package:exe201/controllers/menu_controller.dart';
import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/providers/navigation_provider.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

import '../../utils/app_styles.dart';
import '../others/custom_snackbar.dart';

class HealthPersonalized extends StatelessWidget {
  const HealthPersonalized({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final menusController = Get.find<MenusController>();
    String difference = '';
    if (menusController.menuList.isNotEmpty) {
      var latestMenu = menusController.menuList.reduce((a, b) {
        return a.createdDate!.isAfter(b.createdDate ?? DateTime.now()) ? a : b;
      });

      final currentDate = DateTime.now();
      final latestMenuDate = latestMenu.createdDate;
      difference = currentDate.difference(latestMenuDate!).inDays.toString();
    }
    final size = AppLayout.getSize(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: TextButton(
            onPressed: () {
              Get.find<UserController>().userInfor?.userType != 1
                  ? showCustomTopSnackbar(
                      title: 'Quyền truy cập bị hạn chế',
                      content: 'Tính năng chỉ khả dụng với tài khoản premium')
                  : Provider.of<NavigationProvider>(context, listen: false)
                      .setCurrentIndex(0);
            },
            style: ButtonStyle(
              side: MaterialStateProperty.all(
                BorderSide(
                  color: Styles.text3Color,
                  width: 2,
                ),
              ),
              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
              ),
            ),
            child: Text(
              'Thực đơn premium',
              style: Styles.heading4.copyWith(
                color: Styles.text2Color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          SizedBox(
            width: size.width*0.32,
            child: Text(
              '   Cập nhật ${difference} ngày trước',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          // Spacer(),
          IconButton(
              onPressed: () {
                Get.find<UserController>().userInfor?.userType != 1
                    ? showCustomTopSnackbar(
                        title: 'Quyền truy cập bị hạn chế',
                        content: 'Tính năng chỉ khả dụng với tài khoản premium')
                    : Provider.of<NavigationProvider>(context, listen: false)
                        .setCurrentIndex(0);
              },
              icon: SvgPicture.asset(
                'assets/icons/Group 36250.svg',
                width: size.width * 0.07,
              ))
        ]),
      ],
    );
  }
}
