import 'package:exe201/screens/health_profile.dart';
import 'package:exe201/screens/home_screen.dart';
import 'package:exe201/screens/profile_screen.dart';
import 'package:exe201/screens/reel_shop.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:animated_size_and_fade/animated_size_and_fade.dart';

import '../controllers/menu_controller.dart';
import '../controllers/user_controller.dart';
import '../models/menu_pagination.dart';
import '../providers/navigation_provider.dart';
import '../utils/app_styles.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  final box = GetStorage();
  static final List<Widget> _widgetOption = <Widget>[
    HomeScreen(),
    HealthProfile(),
    ReelShop(),
    ProfileScreen(),
  ];

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final menuPagination = MenuPagination(
        pageNumber: 1,
        pageSize: 10,
        sortField: "",
        sortOrder: 1,
      );
      //Map
      final paginationData = menuPagination.toJson();
      await Get.find<MenusController>().getMenuWithPagination(paginationData);
      await Get.find<UserController>().getUserByID(box.read('user_id'));
    });
  }

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);
    final usableSizeHeight = AppLayout.getUsableHeight(context);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: AnimatedSizeAndFade(
              fadeDuration: Duration(milliseconds: 650),
              child: _widgetOption[navigationProvider.currentIndex],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: usableSizeHeight * 0.09,
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            spreadRadius: 8,
            blurRadius: 5,
            offset: const Offset(0, 1),
          )
        ]),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
          child: BottomNavigationBar(
            elevation: 20,
            currentIndex: navigationProvider.currentIndex,
            backgroundColor: Styles.bgColor,
            selectedItemColor: Styles.text3Color,
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: false,
            showSelectedLabels: true,
            onTap: (index) {
              navigationProvider.setCurrentIndex(index);
            },
            items: [
              BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/home.png',
                  height: usableSizeHeight * 0.03,
                ),
                activeIcon: Image.asset(
                  'assets/icons/home_bold.png',
                  height: usableSizeHeight * 0.03,
                ),
                label: 'Trang chủ',
              ),
              BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/desk.png',
                  height: usableSizeHeight * 0.03,
                ),
                activeIcon: Image.asset(
                  'assets/icons/desk_bold.png',
                  height: usableSizeHeight * 0.03,
                ),
                label: 'Hồ sơ sức khỏe',
              ),
              BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/cart.png',
                  height: usableSizeHeight * 0.03,
                ),
                activeIcon: Image.asset(
                  'assets/icons/cart_bold.png',
                  height: usableSizeHeight * 0.03,
                ),
                label: 'Mua sắm',
              ),
              BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/profile.png',
                  height: usableSizeHeight * 0.03,
                ),
                activeIcon: Image.asset(
                  'assets/icons/profile_bold.png',
                  height: usableSizeHeight * 0.03,
                ),
                label: 'Hồ sơ',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
