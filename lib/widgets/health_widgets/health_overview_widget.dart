import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/health_widgets/healthy_idex%20_model.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../utils/app_styles.dart';
import 'custom_form_dialog.dart';
import 'health_personalized_widget.dart';

class HealthOverview extends StatelessWidget {
  const HealthOverview({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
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
                // Gout (custom category label)
                Row(
                  children: [
                    TextButton(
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
                        'Gout &\nTiểu Đường',
                        style: Styles.heading4.copyWith(
                          color: Styles.text2Color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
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
                      healthStatRow('Blood sugar', '100'),
                      healthStatRow('Uric acid', '100'),
                      healthStatRow('Weight', '100'),
                      healthStatRow('Blood pressure', '100'),
                    ],
                  ),
                ),
                Gap(size.width * 0.01),
                HealthPersonalized(),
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
                                      valueColor: AlwaysStoppedAnimation<Color>(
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
                                  child: SizedBox (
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
                                        borderRadius: BorderRadius.circular(35),
                                      ),
                                    ),
                                    child: Text(
                                      'Tốt',
                                      style: Styles.normal
                                          .copyWith(color: Colors.black),
                                    ),
                                  ),
                                ),),
                              ],
                            ),
                            Align(
                                alignment:
                                    Alignment.centerRight, // Lệch sang phải
                                child: InkWell(
                                    onTap: () {
                                      CustomFormDialog(context);
                                    },
                                    child: Image.asset(
                                      'assets/icons/edit.png',
                                      width: size.width * 0.1,
                                    ))),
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
  }

  Widget healthStatRow(String statName, String statValue) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(statName, style: Styles.normal),
          Text(statValue, style: Styles.normal),
        ],
      ),
    );
  }
}
