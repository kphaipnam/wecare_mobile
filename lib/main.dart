import 'package:exe201/providers/home_provider.dart';
import 'package:exe201/providers/login_provider.dart';
import 'package:exe201/providers/navigation_provider.dart';
import 'package:exe201/providers/register_provider.dart';
import 'package:exe201/providers/survey_provider.dart';
import 'package:exe201/providers/user_provider.dart';
import 'package:exe201/screens/bottom_navigation_bar.dart';
import 'package:exe201/screens/home_screen.dart';
import 'package:exe201/screens/item_detail_screen.dart';
import 'package:exe201/screens/login_screen.dart';
import 'package:exe201/screens/notification_screen.dart';
import 'package:exe201/screens/register_screen.dart';
import 'package:exe201/screens/survey_screen.dart';
import 'package:exe201/screens/welcome_screen.dart';
import 'package:exe201/utils/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:provider/provider.dart';
import 'helper/dependencies.dart' as depen;

Future<void> main() async {
  await dotenv.load(fileName: 'assets/.env');
  await depen.GetXDependencies.init();
  runApp(depen.ProviderDependencies.injectProviders(child: MyApp()));

}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      userProvider.setTokenDefault();
      userProvider.isTokenExpired();
    });
    return GetMaterialApp(
      initialRoute: userProvider.token == null || userProvider.isTokenExpired()
          ? '/'
          : '/navigation',
      getPages: [
        GetPage(
            name: '/',
            page: () => WelcomeScreen(),
            transition: Transition.fade),
        GetPage(
            name: '/navigation',
            page: () => BottomNavigation(),
            transition: Transition.fade),
        GetPage(
            name: '/login',
            page: () => LoginScreen(),
            transition: Transition.fade),
        GetPage(
            name: '/register',
            page: () => RegisterScreen(),
            transition: Transition.fade),
        GetPage(
            name: '/survey',
            page: () => SurveyScreen(),
            transition: Transition.fade),
        GetPage(
            name: '/notify',
            page: () => NotificationScreen(),
            transition: Transition.fade),
        GetPage(
            name: '/menu-detail',
            page: () => ItemDetailScreen(),
            transition: Transition.fade),
      ],
      title: AppConstants.APP_NAME,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),
    );
  }
}
