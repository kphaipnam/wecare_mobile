import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:exe201/providers/external_services_provider.dart';
import 'package:exe201/providers/user_provider.dart';
import 'package:exe201/utils/app_constants.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/health_widgets/custom_form_dialog.dart';
import 'package:exe201/widgets/others/custom_dialog.dart';
import 'package:exe201/widgets/others/custom_snackbar.dart';
import 'package:exe201/widgets/profile_widgets/menu_item_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';

import '../controllers/user_controller.dart';
import '../providers/navigation_provider.dart';
import '../providers/profile_provider.dart';
import '../utils/app_styles.dart';
import '../widgets/others/custom_countdown.dart';
import '../widgets/profile_widgets/user_detail_popup.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final externalProvider = Provider.of<ExternalProvider>(context);
    final box = GetStorage();
    final size = AppLayout.getSize(context);

    return GetBuilder<UserController>(builder: (userController) {
      final userInfor = userController.userInfor;
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: size.width * 0.2,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.menu, color: Styles.text3Color),
            onPressed: () {},
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.search, color: Styles.textColor),
              onPressed: () {
                Provider.of<NavigationProvider>(context, listen: false)
                    .setCurrentIndex(0);
              },
            ),
            IconButton(
              icon: Icon(Icons.settings, color: Styles.text3Color),
              onPressed: () {},
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(size.width * 0.1),
              CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: 50,
                child: ClipOval(
                  child: userController.userInfor != null &&
                          userController.userInfor!.imageUrl != null &&
                          userController.userInfor!.imageUrl!.isNotEmpty
                      ? Image.network(
                          userController.userInfor!.imageUrl!,
                          fit: BoxFit.cover,
                          width: 100,
                          height: 100,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              'assets/icons/profile.png',
                              fit: BoxFit.cover,
                              width: 100,
                              height: 100,
                            );
                          },
                        )
                      : Image.asset(
                          'assets/icons/profile.png',
                          fit: BoxFit.cover,
                          width: 100,
                          height: 100,
                        ),
                ),
              ),
              Gap(size.width * 0.1),

              Text(userInfor?.fullName ?? 'Carely', style: Styles.heading1),
              SizedBox(height: 10),
              InkWell(
                borderRadius: BorderRadius.circular(10),
                customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(0),
                      topRight: Radius.circular(50),
                      bottomLeft: Radius.circular(50)),
                ),
                onTap: () {
                  CustomDialog(
                    title: 'Thông báo chuyển hướng',
                    description:
                        'Đăng kí thành viên để tận hưởng những ưu đãi không giới hạn!',
                    countdownDuration: 5,
                    enableCountdown: true,
                    isReverse: true,
                    cancelText: 'Thôi, không cần nữa',
                    countdownAction: () => externalProvider
                        .openBrowser(AppConstants.ZALO_SUPPORT_LINK),
                  ).showAwesomeDialog(context);
                },
                child: Container(
                  padding: EdgeInsets.all(16.0),
                  child: SvgPicture.asset(
                    'assets/icons/Group 36254.svg',
                    height: 35.0,
                    width: 35.0,
                  ),
                ),
              ),
              // Options list
              Expanded(
                child: ListView(
                  children: [
                    MenuItem(
                      icon: Icons.person,
                      label: 'Tài khoản',
                      onTap: () {
                        // showCustomTopSnackbar(
                        //     title: AppConstants.UNAVAILABLE_TITLE_NOTI,
                        //     content: AppConstants.UNAVAILABLE_DESC_NOTI);
                        UserDetailsPopup.show(
                            context, Get.find<UserController>().userInfor);
                      },
                    ),
                    MenuItem(
                      icon: Icons.store,
                      label: 'Cửa hàng của bạn',
                      onTap: () {
                        showCustomTopSnackbar(
                            title: AppConstants.UNAVAILABLE_TITLE_NOTI,
                            content: AppConstants.UNAVAILABLE_DESC_NOTI);
                      },
                    ),
                    MenuItem(
                      icon: Icons.privacy_tip,
                      label: 'Quyền riêng tư',
                      onTap: () {
                        showCustomTopSnackbar(
                            title: AppConstants.UNAVAILABLE_TITLE_NOTI,
                            content: AppConstants.UNAVAILABLE_DESC_NOTI);
                      },
                    ),
                    MenuItem(
                      icon: Icons.help_outline,
                      label: 'Trợ giúp & Hỗ trợ',
                      onTap: () {
                        CustomDialog(
                          title: 'Thông báo chuyển hướng',
                          description:
                              'Wecare sẽ chuyển hướng bạn đến bộ phận chăm sóc khách hàng!',
                          countdownDuration: 10,
                          enableCountdown: true,
                          isReverse: true,
                          cancelText: 'Thôi, không cần nữa',
                          countdownAction: () => externalProvider
                              .openBrowser(AppConstants.ZALO_SUPPORT_LINK),
                        ).showAwesomeDialog(context);
                      },
                    ),
                    MenuItem(
                      icon: Icons.logout,
                      label: 'Đăng xuất',
                      onTap: () {
                        // profileProvider.startCountdown();
                        // showCountdownDialog(context);
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.question,
                          animType: AnimType.bottomSlide,
                          title: 'Ở lại với chúng mình đi mà!',
                          titleTextStyle: Styles.heading3
                              .copyWith(fontWeight: FontWeight.w700),
                          desc: 'Bạn có muốn đăng xuất tài khoản không?',
                          descTextStyle: Styles.heading4
                              .copyWith(fontWeight: FontWeight.w700),
                          btnCancelColor: Styles.text3Color,
                          btnCancelText: 'Uhm....',
                          btnCancelOnPress: () {},
                          btnOkColor: Styles.text2Color,
                          btnOkText: 'Đăng xuất thôi',
                          btnOkOnPress: () {
                            Provider.of<UserProvider>(context, listen: false)
                                .removeToken();
                            Provider.of<NavigationProvider>(context,
                                    listen: false)
                                .setCurrentIndex(0);
                            Get.offAllNamed('/');
                          },
                        ).show();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
