import 'package:exe201/screens/heath_profile.dart';
import 'package:exe201/screens/home_screen.dart';
import 'package:exe201/screens/profile_screen.dart';
import 'package:exe201/screens/reel_shop.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/navigation_provider.dart';
import '../utils/app_styles.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  @override
  static final List<Widget> _widgetOption = <Widget>[
    HomeScreen(),
    HeathProfile(),
    ReelShop(),
    ProfileScreen(),
  ];

  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);
    final usableSizeHeight = AppLayout.getUsableHeight(context);
    return Scaffold(
        body: Column(
          children: [
            Expanded(
              child: IndexedStack(
                index: navigationProvider.currentIndex,
                children: _widgetOption,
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
                  topRight: Radius.circular(30), topLeft: Radius.circular(30)),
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
            )));
  }
}
