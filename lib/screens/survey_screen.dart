import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../utils/app_styles.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);

    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back_ios_new),
          ),
          toolbarHeight: size.height * 0.1,
          title: Column(children: [
            LinearProgressIndicator(
              minHeight: 8,
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            Padding(
                padding: EdgeInsets.only(top: 15),
                child: Divider(
                  height: 2,
                ))
          ]),
        ),
        body: Padding(padding: EdgeInsets.all(0), child: _survey(context)));
  }
}

Widget _survey(BuildContext context) {
  final size = AppLayout.getSize(context);
  return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Text('Tình trạng sức khỏe hiện tại của bạn',
                style: Styles.heading2),
            Spacer(),
            Image.asset('assets/images/wecare_512.png',
                width: size.width * 0.2),
            Spacer(),
            ElevatedButton(
                onPressed: () {},
                autofocus: true,
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(size.width * 0.9, size.height * 0.2),
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.1,
                      vertical: size.height * 0.05),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: Styles.text2Color, width: 2),
                  ),
                  backgroundColor: Colors.white,
                ),
                child: Text(
                  'Gout',
                  style: Styles.heading2.copyWith(color: Colors.black),
                )),
            Spacer(),
            Container(
              child: InkWell(
                child: Container(
                    width: size.width * 0.9,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(width: 2, color: Styles.text2Color),
                        borderRadius: BorderRadius.all(Radius.circular(8))),
                    child: Padding(
                        padding: EdgeInsets.all(size.width * 0.2),
                        child: Center(
                            child:
                                Text('Tiểu đường', style: Styles.heading2)))),
              ),
            ),
            Spacer(),
            ElevatedButton(
                onPressed: () {},
                autofocus: true,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.4,
                      vertical: size.height * 0.02),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(8), // Tăng giảm độ cong của viền
                    side: BorderSide(
                        color: Colors.blue,
                        width: 2), // Tăng viền và đặt màu cho viền
                  ),
                  backgroundColor: Styles.text2Color,
                ),
                child: Text(
                  'Tiếp tục',
                  style: Styles.heading4.copyWith(color: Colors.white),
                )),
            Spacer(),
          ],
        ),
      ]);
}
