
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';

import '../data/api/api_client.dart';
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
      ],
      child: child,
    );
  }}
