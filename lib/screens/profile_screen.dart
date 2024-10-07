import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/others/custom_dialog.dart';
import 'package:exe201/widgets/others/custom_snackbar.dart';
import 'package:exe201/widgets/profile_widgets/menu_item_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../providers/profile_provider.dart';
import '../utils/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final size = AppLayout.getSize(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: size.width * 0.2,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.green),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.grey),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.settings, color: Colors.green),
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
              foregroundImage: AssetImage('assets/icons/profile.png'),
              foregroundColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              radius: 50,
              backgroundImage: AssetImage('assets/icons/profile.png'),
            ),
            Text('Carely', style: Styles.heading1),
            SizedBox(height: 10),
            // Premium button
            InkWell(
              borderRadius: BorderRadius.circular(10),
              customBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(0),
                    topRight: Radius.circular(50),
                    bottomLeft: Radius.circular(50)),
              ),
              onTap: () {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.info,
                  animType: AnimType.bottomSlide,
                  title: 'Đang chuyển hướng',
                  titleTextStyle: Styles.heading3.copyWith(fontWeight: FontWeight.w700),
                  desc:
                      'Đăng kí thành viên',
                  descTextStyle: Styles.heading4,
                  // btnOkColor: Styles.text2Color,
                  // btnOkText: 'Tôi muốn đăng xuất',
                  // btnOkOnPress: () {
                  //   // Logic khi người dùng muốn đăng xuất
                  // },
                ).show();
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
                      showCustomTopSnackbar(
                          title: 'Tính năg chưa phát triển',
                          content: 'Mời bạn quay lại sau!');
                    },
                  ),
                  MenuItem(
                    icon: Icons.store,
                    label: 'Cửa hàng của bạn',
                    onTap: () {},
                  ),
                  MenuItem(
                    icon: Icons.privacy_tip,
                    label: 'Quyền riêng tư',
                    onTap: () {},
                  ),
                  MenuItem(
                    icon: Icons.help_outline,
                    label: 'Trợ giúp & Hỗ trợ',
                    onTap: () {},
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
                        titleTextStyle: Styles.heading3.copyWith(fontWeight: FontWeight.w700),
                        desc: 'Bạn có muốn đăng xuất tài khoản không?',
                        descTextStyle: Styles.heading4,
                        btnCancelColor: Styles.text3Color,
                        btnCancelText: 'Uhm....',
                        btnCancelOnPress: () {
                        },
                        btnOkColor: Styles.text2Color,
                        btnOkText: 'Đăng xuất thôi',
                        btnOkOnPress: () {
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
  }
}
