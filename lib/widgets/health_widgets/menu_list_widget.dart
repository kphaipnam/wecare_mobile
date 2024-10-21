import 'package:exe201/controllers/diet_plan_controller.dart';
import 'package:exe201/controllers/menu_controller.dart';
import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import '../../models/menu_data.dart';
import '../../models/menu_model.dart';
import '../../utils/app_styles.dart';

class MenuList extends StatefulWidget {
  const MenuList({Key? key}) : super(key: key);

  @override
  _MenuListState createState() => _MenuListState();
}

class _MenuListState extends State<MenuList> {
  List<MenuModel> menuItems = [];
  bool isLoading = true;
  bool hasDietPlanError = false; // New variable to track diet plan error

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Get.find<UserController>()
          .getUserByID(GetStorage().read('user_id'));
      var userController = Get.find<UserController>();
      if (userController.userInfor != null) {
        var dietPlan = userController.userInfor?.dietPlans;
        if (dietPlan != null && dietPlan.isNotEmpty) {
          for (var menuDietPlan in dietPlan[0].menuDietPlans ?? []) {
            var menuData = await Get.find<MenusController>()
                .getMenuById(menuDietPlan.menuId);
            if (menuData != null) {
              menuItems.add(menuData);
              print(menuItems.length);
            } else {
              print('MenuData not found for menuId: ${menuDietPlan.menuId}');
            }
          }
          setState(() {
            isLoading = false;
          });
        } else {
          setState(() {
            hasDietPlanError = true;
            isLoading = false;
          });
        }
      }
    });
  }

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Scaffold(
      backgroundColor: Styles.bgColor,
      body: isLoading // Kiểm tra trạng thái loading
          ? Center(
              child: Center(
                  child: CircularProgressIndicator(
              backgroundColor: Styles.text2Color,
              color: Styles.text3Color,
            )))
          : hasDietPlanError // Check if there's a diet plan error
              ? Center(
                  child: Text(
                    'Danh sách đang trống, lưu menu trong màn hình chính nha',
                    style: Styles.heading3,
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  itemCount: menuItems.length,
                  itemBuilder: (context, index) {
                    print(menuItems[index]);
                    return _buildItemCard(
                        menuItems[index], AlwaysStoppedAnimation(1.0));
                  },
                ),
    );
  }

  Widget _buildItemCard(MenuModel item, Animation<double> animation) {
    final size = AppLayout.getSize(context);
    return FadeTransition(
        opacity: animation,
        child: SizeTransition(
            sizeFactor: animation,
            axisAlignment: 0.0,
            child: InkWell(
                onTap: () {
                  Get.toNamed("/menu-detail",
                      arguments: {'selectedMenu': item});
                },
                child: Card(
                    color: Styles.bgColor,
                    surfaceTintColor: Styles.bgColor,
                    margin: EdgeInsets.only(left: 20, right: 20, bottom: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: Styles.text3Color),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            flex: 1,
                            // Menu's thumbnail
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                item.imageUrl ?? '',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Gap(size.width * 0.02),
                          Expanded(
                            flex: 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.menuName ?? '',
                                    style: Styles.heading4
                                        .copyWith(color: Colors.black)),
                                Text(
                                    item.description!.substring(0, 40) + '....',
                                    style: Styles.heading4),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )))));
  }
}
