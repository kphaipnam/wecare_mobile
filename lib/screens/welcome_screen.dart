import 'package:exe201/providers/user_provider.dart';
import 'package:exe201/screens/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.showWelcomeModal(context); // Automatically show the modal
    });
  }

  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
        backgroundColor: Colors.white,
        body: GestureDetector(
            onTap: () => userProvider.showWelcomeModal(context),
            child: Container(
                child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.asset('assets/images/Group 36251.jpg'),
                    Image.asset('assets/images/Group 36308.jpg'),
                    Image.asset('assets/images/Group 36251.jpg'),
                    Image.asset('assets/images/Group 36308.jpg'),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.asset('assets/images/Group 36308.jpg'),
                    Image.asset('assets/images/Group 36307.jpg'),
                    Image.asset('assets/images/Group 36308.jpg'),
                    Image.asset('assets/images/Group 36307.jpg'),
                  ],
                )
              ],
            ))));
  }
}
