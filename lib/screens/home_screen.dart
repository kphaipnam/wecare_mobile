import 'dart:math';

import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:exe201/controllers/health_metric_controller.dart';
import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/models/menu_model.dart';
import 'package:exe201/models/menu_pagination.dart';
import 'package:exe201/providers/external_services_provider.dart';
import 'package:exe201/utils/app_constants.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/others/custom_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';

import '../controllers/menu_controller.dart';
import '../providers/home_provider.dart';
import '../shimmers/menu_card_shimmer.dart';
import '../utils/app_styles.dart';
import '../widgets/home_widgets/home_appbar_widget.dart';
import '../widgets/home_widgets/item_card_widget.dart';
import '../widgets/home_widgets/popular_menu_widget.dart';
import '../widgets/others/custom_snackbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final box = GetStorage();
  Random random = Random();
  void initState() {
    super.initState();
    CustomDialog(
      title: 'Thông báo',
      description: 'Xin chào',
      enableCountdown: false,
      countdownDuration: 0,
      countdownAction: () async {},
    );
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Get.find<UserController>().getUserByID(box.read('user_id'));
      int isPremium = Get.find<UserController>().userInfor?.userType ?? 0;
      int isType = Get.find<UserController>().userInfor?.diseaseType ?? -1;
      Provider.of<HomeProvider>(context, listen: false)
          .updateDeffaultDisease(isType);
      Provider.of<HomeProvider>(context, listen: false).updateDisease(isType);
      if(isType <0){
        Get.offAndToNamed('/survey');
      }
      print('Premium: ${isPremium}');
      if (isPremium == 1) {
        Provider.of<HomeProvider>(context, listen: false)
            .updateDeffaultDisease(isType);
        await Get.find<MenusController>().getHealthMetricMenu();
      } else {
        final menuPagination = MenuPagination(
          pageNumber: 1,
          pageSize: 10,
          sortField: "",
          sortOrder: 1,
        );
        //Map
        final paginationData = menuPagination.toJson();
        await Get.find<MenusController>().getMenuWithPagination(paginationData);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final externalProvider = Provider.of<ExternalProvider>(context);
    final size = AppLayout.getSize(context);
    final usableHeight = AppLayout.getUsableHeight(context);
    return Scaffold(
        backgroundColor: Styles.bgColor,
        appBar: AppBar(
          toolbarHeight: usableHeight * 0.08,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: CustomAppBar(),
        ),
        body: Container(
          decoration: BoxDecoration(color: Styles.bgColor),
          margin: EdgeInsets.only(top: 10, right: 30, left: 30),
          child: RefreshIndicator(
            color: Styles.text2Color,
            onRefresh: () async {
              final _default = Provider.of<HomeProvider>(context, listen: false)
                  .isDefaultDisease;
              Provider.of<HomeProvider>(context, listen: false)
                  .updateDisease(_default);
              final menuPagination = MenuPagination(
                pageNumber: 1,
                pageSize: 10,
                sortField: "",
                sortOrder: 1,
              );

              await Get.find<MenusController>()
                  .getMenuWithPagination(menuPagination.toJson());
            },
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    textAlign: TextAlign.left,
                    text: TextSpan(children: [
                      TextSpan(
                        text: 'Khám phá',
                        style: TextStyle(
                          fontSize: Styles.heading1.fontSize,
                          fontWeight: FontWeight.w100,
                          color: Styles.heading1.color,
                        ),
                      ),
                      TextSpan(
                        text: '\nthực đơn',
                        style: TextStyle(
                          fontSize: Styles.heading1.fontSize,
                          fontWeight: Styles.heading1.fontWeight,
                          color: Styles.heading1.color,
                        ),
                      ),
                    ]),
                  ),
                  SizedBox(height: 16),
                  // Search Bar
                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.search, color: Colors.grey),
                              SizedBox(width: 8),
                              Flexible(
                                child: Center(
                                  child: TextFormField(
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Tìm kiếm menu tại đây!",
                                      suffix: IconButton(
                                        onPressed: () {},
                                        color: Colors.grey,
                                        iconSize: 10,
                                        icon: Icon(Icons.clear),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Gap(size.width * 0.01),
                      IconButton(
                          onPressed: () => Get.find<UserController>()
                                      .userInfor
                                      ?.userType ==
                                  1
                              ? CustomDialog(
                                  title: 'Thông báo chuyển hướng',
                                  description:
                                      'Wecare sẽ kết nối bạn với các bác sĩ',
                                  countdownDuration: 15,
                                  countdownAction: () => externalProvider
                                      .openContactAppWithPhoneNumber(
                                          AppConstants.getRandomZaloLink()),
                                  enableCountdown: true,
                                  cancelText: 'À thôi, không cần',
                                ).showAwesomeDialog(context)
                              : showCustomTopSnackbar(
                                  title: 'Quyền truy cập bị hạn chế',
                                  content:
                                      'Tính năng này chỉ khả dụng với tài khoản premium'),
                          icon: SvgPicture.asset('assets/icons/Chat_fill.svg'))
                    ],
                  ),
                  Gap(size.height * 0.02),
                  Text(
                    'Phổ biến',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Gap(size.height * 0.02),
                  Container(
                    height: size.height * 0.25,
                    child: PopularMenuItem(size: size),
                  ),
                  Gap(size.height * 0.02),
                  AnimatedSizeAndFade(
                    fadeDuration: Duration(milliseconds: 600),
                    fadeInCurve:Curves.easeInOutBack,
                    fadeOutCurve: Curves.easeInOutBack,
                    child:
                        GetBuilder<UserController>(builder: (userController) {
                      return GetBuilder<MenusController>(
                          builder: (menuController) {
                        return menuController.isLasted == false
                            ? menuController.isPremium == true
                                ? Provider.of<HomeProvider>(context)
                                            .isDisease ==
                                        2
                                    ? RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Thực đơn Premium cho',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' \nCả 2',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Styles.text3Color,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' loại bệnh',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Styles
                                                    .text2Color,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : Provider.of<HomeProvider>(context)
                                                .isDisease ==
                                            1
                                        ? RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Thực đơn Premium ',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors
                                                        .black,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: '\nGout',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Styles.text3Color,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        : RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Thực đơn Premium ',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: '\nTiểu đường',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Styles.text2Color,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                : Provider.of<HomeProvider>(context)
                                            .isDisease ==
                                        2
                                    ? RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  'Gợi ý thực đơn cho người bị',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' \nCả 2',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Styles.text3Color,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' loại bệnh',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Styles
                                                    .text2Color, // Màu chữ cho phần thứ hai
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : Provider.of<HomeProvider>(context)
                                                .isDisease ==
                                            1
                                        ? RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Gợi ý cho bệnh ',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: 'Gout',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Styles.text3Color,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        : RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Gợi ý cho bệnh ',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: 'Tiểu đường',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Styles.text2Color,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                            : Text(
                                'Thực đơn mới nhất',
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold),
                              );
                      });
                    }),
                  ),
                  Gap(size.height * 0.02),
                  GetBuilder<MenusController>(
                    builder: (menuController) {
                      return Consumer<HomeProvider>(
                        builder: (context, homeProvider, child) {
                          print(homeProvider.isDefaultDisease);
                          print(homeProvider.isDisease);
                          final filteredMenuList =
                              menuController.menuList.where((menu) {
                            if (homeProvider.isDisease !=
                                homeProvider.isDefaultDisease) {
                              return menu.suitableFor ==
                                      homeProvider.isDisease ||
                                  menu.suitableFor == 2;
                            } else {
                              if (homeProvider.isDefaultDisease == 2 &&
                                  homeProvider.isDisease ==
                                      homeProvider.isDefaultDisease) {
                                return menu.suitableFor == 2;
                              } else {
                                return menu.suitableFor ==
                                        homeProvider.isDefaultDisease ||
                                    menu.suitableFor == 2;
                              }
                            }
                          }).toList();
                          print(filteredMenuList.toList());
                          if (menuController.isLoading) {
                            return GridView.builder(
                              shrinkWrap: true,
                              itemCount: 10,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return MenuCardShimmer();
                              },
                            );
                          } else {
                            return Column(
                              children: [
                                filteredMenuList.isEmpty
                                    ? Center(
                                        child: Text(
                                          'Không có menu nào rồi :( ',
                                          style: Styles.heading3,
                                        ),
                                      )
                                    : GridView.builder(
                                        shrinkWrap: true,
                                        itemCount: filteredMenuList.length,
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          crossAxisSpacing: 8,
                                          mainAxisSpacing: 8,
                                        ),
                                        physics: NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          return SuggestedMenuItem(
                                            index: index,
                                            menu: filteredMenuList[index],
                                          );
                                        },
                                      ),
                                Gap(10),
                                menuController.isLasted == false
                                    ? ElevatedButton(
                                        onPressed: () async {
                                          if (menuController.isPremium ==
                                              true) {
                                            return;
                                          }
                                          final menuPagination = MenuPagination(
                                            pageNumber: 1,
                                            pageSize:
                                                menuController.menuList.length +
                                                    10,
                                            sortField: "",
                                            sortOrder: 1,
                                          );
                                          final paginationData =
                                              menuPagination.toJson();
                                          await Get.find<MenusController>()
                                              .getMenuWithPagination(
                                                  paginationData);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Styles
                                              .text2Color, // Đặt màu nền từ Styles.text3Color
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Xem thêm',
                                            style: Styles.normal2.copyWith(
                                              color: Colors.white,
                                              fontSize: 17,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                      )
                                    : SizedBox.shrink(),
                                Gap(10),
                              ],
                            );
                          }
                        },
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
