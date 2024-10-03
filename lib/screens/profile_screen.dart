import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/profile_widgets/menu_item_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../utils/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size= AppLayout.getSize(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: size.width*0.2,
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
              radius: 50,
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
            Text(
              'Carely',
              style: Styles.heading1
            ),
            SizedBox(height: 10),
            // Premium button
            IconButton(onPressed: (){}, icon: SvgPicture.asset('assets/icons/Group 36254.svg',), ),
            // Options list
            Expanded(
              child: ListView(
                children: [
                  MenuItem(
                    icon: Icons.person,
                    label: 'Tài khoản',
                    onTap: () {},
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
                    onTap: () {},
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
