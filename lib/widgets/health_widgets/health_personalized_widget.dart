import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../utils/app_styles.dart';

class HealthPersonalized extends StatelessWidget {
  const HealthPersonalized({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      SizedBox(
      width: double.infinity, // Đặt chiều rộng tối đa
      child:TextButton(
          onPressed: () {},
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
            'Thực đơn cá nhân',
            style: Styles.heading4.copyWith(
              color: Styles.text2Color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          Text(
            'Update 3 days ago\n3 menu available',
            style: TextStyle(color: Colors.grey),
          ),
          IconButton(
              onPressed: () {},
              icon: SvgPicture.asset('assets/icons/Group 36250.svg', width: size.width* 0.07,))
        ]),
      ],
    );
  }
}
