import 'package:exe201/controllers/user_controller.dart';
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
import '../utils/app_styles.dart';
import '../widgets/home_widgets/home_appbar_widget.dart';
import '../widgets/home_widgets/item_card_widget.dart';
import '../widgets/home_widgets/popular_menu_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final box = GetStorage();
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final menuPagination = MenuPagination(
        pageNumber: 1,
        pageSize: 10,
        sortField: "",
        sortOrder: 1,
      );
      //Map
      final paginationData = menuPagination.toJson();
     await Get.find<MenusController>().getMenuWithPagination(paginationData);
     await Get.find<UserController>().getUserByID(box.read('user_id'));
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
                      onPressed: () => CustomDialog(
                            title: 'Thông báo chuyển hướng',
                            description: 'Wecare sẽ kết nối bạn với các bác sĩ',
                            countdownDuration: 15,
                            countdownAction: () =>
                                externalProvider.openContactAppWithPhoneNumber(
                                    AppConstants.ZALO_SUPPORT_PHONENUMBER),
                            enableCountdown: true,
                            cancelText: 'À thôi, không cần',
                          ).showAwesomeDialog(context),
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
              Text(
                'Gợi ý thực đơn',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Gap(size.height * 0.02),
              GetBuilder<MenusController>(builder: (menuController) {
                if (menuController.isLoading) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return menuController.menuList.isEmpty
                      ? Center(
                          child: Text('Doesn"t have any menu',
                              style: Styles.heading3))
                      : GridView.count(
                          shrinkWrap: true,
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          physics: NeverScrollableScrollPhysics(),
                          children: List.generate(4, (index) {
                            return SuggestedMenuItem(index: index);
                          }),
                        );
                }
              })
            ],
          ),
        ),
      ),
    );
  }
}
