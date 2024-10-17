import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

import '../../providers/navigation_provider.dart';
import '../../screens/bottom_navigation_bar.dart';

class CustomAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    final navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);
    return GetBuilder<UserController>(builder: (userController) {
      return Container(
        margin: EdgeInsets.only(bottom: 10, left: 10, right: 10, top: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset('assets/images/wecare_512.png', height: 74),
              ],
            ),
            Row(
              children: [
                IconButton(
                  icon: SvgPicture.asset('assets/icons/Bell_pin_fill.svg'),
                  onPressed: () {
                    Get.toNamed('/notify');
                  },
                ),
                IconButton(
                  onPressed: () {
                    navigationProvider.setCurrentIndex(3);
                  },
                  icon: CircleAvatar(
                    backgroundColor: Colors.transparent,
                    radius: 20,
                    child: ClipOval(
                      child: userController.userInfor != null
                          ? Image.network(
                              userController.userInfor!.imageUrl ?? 'null',
                              fit: BoxFit.cover,
                              width: 40,
                              height: 40,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  'assets/icons/profile.png',
                                  fit: BoxFit.cover,
                                  width: size.width * 0.08,
                                );
                              },
                            )
                          : Image.asset(
                              'assets/icons/profile.png',
                              fit: BoxFit.cover,
                              width: size.width * 0.08,
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
