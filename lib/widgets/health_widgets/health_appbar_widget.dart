import 'package:exe201/controllers/health_metric_controller.dart';
import 'package:exe201/controllers/menu_controller.dart';
import 'package:exe201/providers/health_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

import '../../utils/app_styles.dart';

class HealthAppBar extends StatelessWidget {
  final Size size;
  final HealthProvider healthProvider;
  const HealthAppBar({required this.size, required this.healthProvider});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextButton(
            onPressed: () {
              healthProvider.setPage(0);
              Get.find<HealthMetricController>().getHealthMetric();
            },
            child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  border: healthProvider.page == 0
                      ? Border.all(color: Styles.text3Color, width: 2)
                      : null,
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: healthProvider.page == 0
                    ? Text(
                        'Hồ sơ sức khỏe',
                        style:
                            Styles.heading2.copyWith(color: Styles.text2Color),
                      )
                    : Text(
                        'Hồ sơ sức khỏe',
                        style:
                            Styles.heading2.copyWith(color: Styles.textColor),
                      )),
          ),
          TextButton(
            onPressed: () {
              healthProvider.setPage(1);
            },
            child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  border: healthProvider.page == 1
                      ? Border.all(color: Styles.text3Color, width: 2)
                      : null,
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: healthProvider.page == 1
                    ? Text(
                        'Menu',
                        style:
                            Styles.heading2.copyWith(color: Styles.text2Color),
                      )
                    : Text(
                        'Menu',
                        style:
                            Styles.heading2.copyWith(color: Styles.textColor),
                      )),
          ),
        ],
      ),
    );
  }
}
