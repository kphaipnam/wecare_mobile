import 'package:exe201/providers/navigation_provider.dart';
import 'package:exe201/providers/user_provider.dart';
import 'package:exe201/screens/bottom_navigation_bar.dart';
import 'package:exe201/screens/home_screen.dart';
import 'package:exe201/screens/login_screen.dart';
import 'package:exe201/screens/register_screen.dart';
import 'package:exe201/screens/welcome_screen.dart';
import 'package:exe201/utils/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:provider/provider.dart';
import 'helper/dependencies.dart' as depen;

Future<void> main() async {
  await dotenv.load(fileName: 'assets/.env');
  await depen.inti();
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => NavigationProvider()),
    ChangeNotifierProvider(create: (_) => UserProvider()),
  ], child: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    userProvider.setTokenDefault();
    return GetMaterialApp(
        initialRoute: userProvider.token == null || userProvider.isTokenExpired() ? '/' : '/home',
        getPages: [
          GetPage(name: '/', page: () => WelcomeScreen()),
          GetPage(name: '/home', page: () => BottomNavigation()),
          GetPage(name: '/login', page: () => LoginScreen()),
          GetPage(name: '/register', page: () => RegisterScreen()),
        ],
        title: AppConstants.APP_NAME,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
          useMaterial3: true,
        ),);
  }
}
