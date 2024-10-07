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
    final navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);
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
                  backgroundImage: AssetImage('assets/icons/profile.png'),
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
