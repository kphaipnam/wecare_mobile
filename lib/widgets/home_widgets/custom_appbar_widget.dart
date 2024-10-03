import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
                onPressed: () {},
              ),
              CircleAvatar(
                backgroundImage: AssetImage('assets/icons/profile.png'),
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.grey,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
