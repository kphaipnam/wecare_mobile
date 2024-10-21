import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:exe201/controllers/diet_plan_controller.dart';
import 'package:exe201/controllers/health_metric_controller.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/health_widgets/health_appbar_widget.dart';
import 'package:exe201/widgets/health_widgets/health_overview_widget.dart';
import 'package:exe201/widgets/health_widgets/health_personalized_widget.dart';
import 'package:exe201/widgets/health_widgets/health_report_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

import '../controllers/menu_controller.dart';
import '../controllers/user_controller.dart';
import '../providers/health_provider.dart';
import '../providers/home_provider.dart';
import '../utils/app_styles.dart';
import '../widgets/health_widgets/menu_list_widget.dart';

class HealthProfile extends StatefulWidget {
  const HealthProfile({super.key});

  @override
  State<HealthProfile> createState() => _HealthProfileState();
}

class _HealthProfileState extends State<HealthProfile> {
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<HomeProvider>(context, listen: false).updateDisease(6);
      if (Get.find<UserController>().userInfor!.userType == 1) {
        await Get.find<HealthMetricController>().getHealthMetric();
      } else {
        await Get.find<HealthMetricController>().getHealthMetric();
        if (await Get.find<HealthMetricController>()
                .healthMetricList?[0]
                .user!
                .userType ==
            null) {
          // Get.offAllNamed('/survey');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final usableHeight = AppLayout.getUsableHeight(context);
    final size = AppLayout.getSize(context);
    final healthProvider = Provider.of<HealthProvider>(context, listen: true);
    return Scaffold(
        backgroundColor: Styles.bgColor,
        appBar: AppBar(
          centerTitle: true,
          toolbarHeight: usableHeight * 0.08,
          title: HealthAppBar(
            size: size,
            healthProvider: healthProvider,
          ),
        ),
        body: AnimatedSizeAndFade(
            fadeDuration: Duration(milliseconds: 650),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: healthProvider.page == 0
                  ? Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(size.width * 0.05),
                          HealthOverview(),
                          Gap(size.width * 0.05),
                          HealthReport(),
                        ],
                      ),
                    )
                  : ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: size.height,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: MenuList(),
                      ),
                    ),
            )));
  }
}
