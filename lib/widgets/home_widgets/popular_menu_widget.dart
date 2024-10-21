import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:exe201/controllers/menu_controller.dart';
import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/providers/home_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import '../../models/menu_pagination.dart';
import '../../utils/app_styles.dart';
import '../others/custom_snackbar.dart';

class PopularMenuItem extends StatelessWidget {
  final Size size;

  const PopularMenuItem({required this.size});

  @override
  Widget build(BuildContext context) {
    final userController = Get.find<UserController>();
    return Container(
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Provider.of<HomeProvider>(context, listen: false)
                              .updateDisease(1);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Styles.cardColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/card_0.png',
                                height: size.height * 0.1,
                              ),
                              Text(
                                'Gout',
                                style: Styles.normal.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Gap(10),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Provider.of<HomeProvider>(context, listen: false)
                              .updateDisease(0);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Styles.cardColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/card_1.png',
                                height: size.height * 0.1,
                              ),
                              Text(
                                'Tiểu đường',
                                style: Styles.normal.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                Gap(10),
                GetBuilder<UserController>(builder: (userController) {
                  return userController.userInfor == null
                      ? Center(
                          child: CircularProgressIndicator(
                            color: Styles.text2Color,
                          ),
                        )
                      : Flexible(
                          child: InkWell(
                          onTap: () async {
                            if (userController.userInfor != null &&
                                userController.userInfor!.userType == 1) {
                              Get.find<MenusController>().getHealthMetricMenu();
                            } else {
                              showCustomTopSnackbar(
                                title: 'Đã hết rồi',
                                content:
                                    'Chúng mình vẫn đang làm việc để có thể hỗ trợ nhiều loại bệnh hơn!',
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Styles.cardColor,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Expanded(
                                  child: userController.userInfor!.userType == 1
                                      ? Stack(children: [
                                          Opacity(
                                            opacity: 0.5,
                                            child: Image.asset(
                                              'assets/images/card_3.png',
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Center(
                                            child: Text(
                                              'Premium',
                                              style: Styles.normal.copyWith(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w900,
                                                color: Colors.black,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ])
                                      : Opacity(
                                          opacity: 0.7,
                                          child: AnimatedSizeAndFade(
                                            fadeInCurve:
                                                Easing.legacyAccelerate,
                                            fadeOutCurve:
                                                Easing.legacyAccelerate,
                                            sizeCurve: Curves.linear,
                                            sizeDuration:
                                                Duration(milliseconds: 300),
                                            fadeDuration:
                                                Duration(milliseconds: 400),
                                            child: Image.asset(
                                              'assets/images/card_3.png',
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          ),
                        ));
                }),
              ],
            ),
          ),
          Gap(10),
          Expanded(
            child: InkWell(
              onTap: () async {
                Provider.of<HomeProvider>(context, listen: false).updateDisease(
                    Provider.of<HomeProvider>(context, listen: false)
                        .isDefaultDisease);
                await Get.find<MenusController>().getLastedMenus();
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Styles.cardColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/images/card_2.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Gap(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          'Thực đơn \nmới nhất',
                          style: Styles.normal.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        Spacer(),
                        Flexible(
                          child: Image(
                            image:
                                AssetImage('assets/images/increase_arrow.png'),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
