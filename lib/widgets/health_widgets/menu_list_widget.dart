import 'package:exe201/controllers/diet_plan_controller.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../utils/app_styles.dart';

class MenuList extends StatefulWidget {
  const MenuList({Key? key}) : super(key: key);

  @override
  _MenuListState createState() => _MenuListState();
}

class _MenuListState extends State<MenuList> {
  final List<String> menuItems = [
    'Tên 1',
    'Tên 2',
    'Tên 3',
    'Tên 4',
    'Tên 5',
  ];
  void initState()  {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Get.find<DietPlanController>().getDietPlan();
    });
  }

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Scaffold(
      body: AnimatedList(
        key: _listKey,
        initialItemCount: menuItems.length,
        itemBuilder: (context, index, animation) {
          return _buildItemCard(menuItems[index], animation);
        },
      ),
    );
  }

  Widget _buildItemCard(String item, Animation<double> animation) {
    final size = AppLayout.getSize(context);
    return FadeTransition(
        opacity: animation,
        child: SizeTransition(
            sizeFactor: animation,
            axisAlignment: 0.0,
            child: Card(
                color: Styles.bgColor,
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
                        child: Image.asset(
                          'assets/images/wecare_36.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Gap(size.width * 0.02),
                      Expanded(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item, style: Styles.heading4),
                            Text('Đây là mô tả ngắn....',
                                style: Styles.heading4),
                          ],
                        ),
                      ),
                    ],
                  ),
                ))));
  }
}
