import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/material.dart';

import '../../utils/app_styles.dart';

class HealthReport extends StatelessWidget {
  const HealthReport({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Báo cáo sức khỏe',
            style: Styles.heading2
                .copyWith(color: Colors.black, fontWeight: FontWeight.w700)),
        SizedBox(height: 8),
        healthReportGraph(size),
      ],
    );
  }

  Widget healthReportGraph(Size size) {
    return Container(
      height: size.height * 0.3,
      // padding: EdgeInsets.all(16),
      // decoration: BoxDecoration(
      //   border: Border.all(color: Colors.grey[300]!),
      //   borderRadius: BorderRadius.circular(16),
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Text('Bạn có vẻ ổn',
                style: Styles.heading4.copyWith(color: Colors.black)),
          ]),
          Expanded(
            child: Center(
              child: AnimatedSizeAndFade(
                fadeInCurve: Easing.legacyAccelerate,
                fadeOutCurve: Easing.legacyAccelerate,
                sizeCurve: Curves.linear,
                sizeDuration: Duration(milliseconds: 300),
                fadeDuration: Duration(milliseconds: 400),
                child: Image.asset(
                  'assets/images/health_report_chart.png', // Placeholder image for the graph
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
