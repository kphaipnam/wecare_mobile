import 'package:exe201/controllers/health_metric_controller.dart';
import 'package:exe201/controllers/menu_controller.dart';
import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/data/repository/diet_plan_repository.dart';
import 'package:exe201/data/repository/health_metric_repository.dart';
import 'package:exe201/data/repository/menu_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';

import '../controllers/diet_plan_controller.dart';
import '../data/api/api_client.dart';
import '../data/repository/user_repository.dart';
import '../providers/detail_provider.dart';
import '../providers/external_services_provider.dart';
import '../providers/health_provider.dart';
import '../providers/home_provider.dart';
import '../providers/login_provider.dart';
import '../providers/navigation_provider.dart';
import '../providers/profile_provider.dart';
import '../providers/register_provider.dart';
import '../providers/survey_provider.dart';
import '../providers/user_provider.dart';

class GetXDependencies {
  static Future<void> init() async {
    await GetStorage.init();
    String BaseUrl = dotenv.env['BASE_URL'] ?? 'none';
    Get.lazyPut(()=>UserProvider());
    Get.lazyPut(() => ApiClient(appBaseUrl: BaseUrl),fenix: true);
    Get.lazyPut(() => UserController(userPro: Get.put(UserProvider()), userRe: Get.find()),fenix: true);
    Get.lazyPut(() => UserRepository(apiClient: Get.find()),fenix: true);
    Get.lazyPut(() => MenusController(menuRepo: Get.find()),fenix: true,);
    Get.lazyPut(() => MenusController(menuRepo: Get.find()),fenix: true,);
    Get.lazyPut(() => MenuRepository(apiClient: Get.find()),fenix: true);
    Get.lazyPut(() => HealthMetricController(
          healthMetricRepo: Get.find(),
          healthPro: Get.put(HealthProvider()),
        ), fenix: true);
    Get.lazyPut(() => HealthMetricRepository(apiClient: Get.find()));
    Get.lazyPut(() => DietPlanController(dietPlanRepo: Get.find()),fenix: true,);
    Get.lazyPut(() => DietPlanRepository(apiClient: Get.find()), fenix: true);
  }
}

class ProviderDependencies {
  static Widget injectProviders({required Widget child}) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => SurveyProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => HealthProvider()),
        ChangeNotifierProvider(create: (_) => ExternalProvider()),
        ChangeNotifierProvider(create: (_) => DetailProvider()),
      ],
      child: child,
    );
  }
}
