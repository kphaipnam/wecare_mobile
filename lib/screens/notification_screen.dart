import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

import '../utils/app_styles.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Scaffold(
      backgroundColor: Styles.bgColor,

      appBar: AppBar(
        backgroundColor: Styles.bgColor,
        surfaceTintColor: Colors.white,
        bottomOpacity: 0.5,
        elevation: 0,
        toolbarHeight: size.width * 0.3,
        title: Text('Thông báo', style: Styles.heading2),
        centerTitle: true,
      ),
      body: Expanded(
          child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return  Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Styles.text3Color)),
              margin: EdgeInsets.only(left: 20, right: 20, bottom: 15),
              child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                Flexible(flex: 1,child: Image.asset('assets/images/wecare_36.png', fit: BoxFit.cover,),),
                Gap(size.width*0.02),
                Expanded(flex: 5, child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Carely', style: Styles.heading4),
                    Text('Đây là thông báo của app', style: Styles.heading4)
                  ],
                )),
              ]));
        },
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(20),
      )),
    );
  }
}
