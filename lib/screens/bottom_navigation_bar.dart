import 'package:exe201/screens/home_screen.dart';
import 'package:exe201/screens/profile_screen.dart';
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
    ProfileScreen(),

  ];

  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationProvider.currentIndex,
        backgroundColor: Styles.cardColor,
        selectedItemColor: Styles.text2Color,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: false,
        showSelectedLabels: true,
        onTap: (index) {
          navigationProvider.setCurrentIndex(index);
        },
        items: [
          BottomNavigationBarItem(
            icon:  Icon(
              Icons.home_filled,
              size: AppLayout.getScreenHeight(context)*0.04,
              color: Styles.text2Color,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.list_alt_outlined,
              size: AppLayout.getScreenHeight(context)*0.04,
            ),
            activeIcon: Icon(
              Icons.list_alt_rounded,
              size: AppLayout.getScreenHeight(context)*0.04,
              color: Styles.text2Color,
            ),
            label: 'Profile',
          ),

        ],
      ),
    );

  }
}
