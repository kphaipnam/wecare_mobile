import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/models/user_model.dart';
import 'package:exe201/providers/user_provider.dart';
import 'package:exe201/utils/app_constants.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/health_widgets/healthy_idex%20_model.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../controllers/health_metric_controller.dart';
import '../../utils/app_styles.dart';
import '../others/custom_snackbar.dart';
import 'custom_form_dialog.dart';
import 'health_personalized_widget.dart';

class HealthOverview extends StatelessWidget {
  const HealthOverview({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return GetBuilder<HealthMetricController>(builder: (healthController) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tổng quan',
              style: Styles.heading2
                  .copyWith(color: Colors.black, fontWeight: FontWeight.w700)),
          Gap(size.width * 0.01),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Left Panel - Health Stats
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GetBuilder<HealthMetricController>(
                          builder: (healthController) {
                        if (healthController.healthMetricList != null &&
                            healthController.healthMetricList!.isNotEmpty &&
                            healthController.healthMetricList![0].user !=
                                null) {
                          int diseaseType = healthController
                                  .healthMetricList![0].user?.diseaseType ??
                              0;

                          String buttonText = diseaseType == 2
                              ? 'Gout &\nTiểu Đường'
                              : diseaseType == 1
                                  ? 'Gout'
                                  : 'Tiểu Đường';
                          return GetBuilder<UserController>(
                              builder: (userController) {
                            return TextButton(
                                onPressed: () async {
                                  int nextDiseaseType = (diseaseType + 1) % 3;
                                  var data = UserModel(
                                    diseaseType: nextDiseaseType,
                                  );
                                  await userController.updateDiseaseType(
                                      data: data);
                                  await healthController.getHealthMetric();
                                },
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
                                child: AnimatedSizeAndFade(
                                    fadeDuration: Duration(milliseconds: 300),
                                    fadeInCurve: Curves.easeInCirc,
                                    child: Text(
                                      buttonText,
                                      style: Styles.heading4.copyWith(
                                        color: Styles.text2Color,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    )));
                          });
                        } else {
                          return Text('No data available');
                        }
                      }),
                      Spacer(),
                      Image.asset(
                        'assets/icons/health_list.png',
                        width: size.width * 0.08,
                      )
                    ],
                  ),
                  SizedBox(height: 8),
                  Container(
                      decoration: BoxDecoration(
                          color: Styles.cardColor,
                          borderRadius: BorderRadius.circular(15)),
                      padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          healthStatRow(
                            'Đường huyết',
                            (healthController.healthMetricList?.isNotEmpty ??
                                    false)
                                ? healthController
                                    .healthMetricList![0].bloodSugar
                                    .toString()
                                : 'N/A',
                          ),
                          healthStatRow(
                            'Axit urid',
                            (healthController.healthMetricList?.isNotEmpty ??
                                    false)
                                ? healthController.healthMetricList![0].uricAcid
                                    .toString()
                                : 'N/A',
                          ),
                          healthStatRow(
                            'Cân nặng',
                            (healthController.healthMetricList?.isNotEmpty ??
                                    false)
                                ? healthController.healthMetricList![0].weight
                                    .toString()
                                : 'N/A',
                          ),
                          healthStatRow(
                            'Huyết áp',
                            (healthController.healthMetricList?.isNotEmpty ??
                                    false)
                                ? healthController
                                    .healthMetricList![0].bloodPressure
                                    .toString()
                                : '0 / 0',
                          ),
                        ],
                      )),
                  Gap(size.width * 0.01),
                  HealthPersonalized()
                ],
              ),
            ),
            SizedBox(width: 16),
            // Right Panel - Health input
            Expanded(
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      width: size.width * 0.4,
                      height: size.width * 0.62,
                      decoration: BoxDecoration(
                        color: Styles.cardColor,
                        borderRadius: BorderRadius.circular(35),
                      ),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: constraints.maxWidth * 0.9,
                                    height: constraints.maxWidth * 0.9,
                                    child: Container(
                                      margin: EdgeInsets.all(10),
                                      child: CircularProgressIndicator(
                                        value: 0.9,
                                        strokeWidth: 10,
                                        backgroundColor: Styles.bgColor,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Styles.cardColor2),
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Chỉ số \nsức khỏe',
                                    style: Styles.normal.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  Positioned(
                                    right: 0,
                                    child: SizedBox(
                                      height: 30,
                                      width: 50,
                                      child: TextButton(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          backgroundColor: Styles.bgColor,
                                          side: BorderSide(
                                            color: Styles.text2Color,
                                            width: 2,
                                          ),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 0, vertical: 0),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(35),
                                          ),
                                        ),
                                        child: Text(
                                          'Tốt',
                                          style: Styles.normal
                                              .copyWith(color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                  alignment:
                                      Alignment.centerRight, // Lệch sang phải
                                  child: GetBuilder<UserController>(
                                      builder: (userController) {
                                    return InkWell(
                                        onTap: () {
                                          userController.userInfor!.userType ==
                                                  1
                                              ? CustomFormDialog(context)
                                              : showCustomTopSnackbar(
                                                  title: AppConstants
                                                      .UNAVAILABLE_TITLE_NOTI,
                                                  content: AppConstants
                                                      .UNAVAILABLE_DESC_NOTI);
                                        },
                                        child: Image.asset(
                                          'assets/icons/edit.png',
                                          width: size.width * 0.1,
                                        ));
                                  }))
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            )
          ]),
        ],
      );
    });
  }

  Widget healthStatRow(String statName, String statValue) {
    return AnimatedSizeAndFade(
        fadeDuration: Duration(milliseconds: 300),
        fadeInCurve: Easing.emphasizedDecelerate,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(statName, style: Styles.normal),
              Text(statValue, style: Styles.normal),
            ],
          ),
        ));
  }
}
