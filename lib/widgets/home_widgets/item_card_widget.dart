import 'dart:ui';

import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controllers/diet_plan_controller.dart';
import '../../models/menu_model.dart';
import '../../utils/app_styles.dart';

class SuggestedMenuItem extends StatelessWidget {
  final int index;
  MenuModel menu;
  SuggestedMenuItem({required this.index, required this.menu});

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return InkWell(
        onTap: () {
          Get.toNamed("/menu-detail", arguments: {'selectedMenu': menu});
        },
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Styles.cardColor,
            ),
            child: Container(
                margin: EdgeInsets.only(left: 10, right: 10, top: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: menu.imageUrl != null
                          ? Image.network(
                              menu.imageUrl ?? 'null',
                              fit: BoxFit.cover,
                            )
                          : Image.asset('assets/images/card_preview.png'),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(5),
                          margin: EdgeInsets.only(left: 10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Styles.text3Color)),
                          child: SizedBox(
                            width: size.width * 0.18,
                            child: Text(
                              menu.menuName ?? 'Error',
                              style: Styles.normal.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              softWrap: true,
                            ),
                          ),
                        ),
                        // Spacer(),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        //   children: [
                        //   Text('200', style: Styles.normal.copyWith(
                        //     color: Styles.text2Color
                        //   )),
                        IconButton(
                            onPressed: () async {
                              final dietPlanController = Get.find<DietPlanController>();
                              await dietPlanController.createDietPlan();
                              await dietPlanController.getDietPlan();
                            },
                            icon: FaIcon(
                              FontAwesomeIcons.heart,
                              color: Styles.text3Color,
                              semanticLabel: 'null',
                            )),
                        // ]
                        // )
                      ],
                    )
                  ],
                ))));
  }
}
