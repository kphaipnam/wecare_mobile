import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/app_styles.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: size.width * 0.3,
        title: Text('Thông báo', style: Styles.heading2),
        centerTitle: true,
      ),
      body: Expanded(
          child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Styles.text3Color)
            ),
            margin: EdgeInsets.only(left: 20, right: 20, bottom: 15),
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [Text('Carely', style: Styles.heading4)],
              ),
              Text('Đây là thông báo của app', style: Styles.heading4)
            ],
          ));
        },
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(20),
      )),
    );
  }
}
