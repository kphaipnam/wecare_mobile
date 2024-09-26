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
  void initState(){
    super.initState();

  }
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return  Scaffold(
        backgroundColor: Colors.white,
        body: InkWell( onTap: () => userProvider.showWelcomeModal(context), child:Column( mainAxisAlignment:MainAxisAlignment.center, children: [
          Center(child: Text("Test")),
        ])));
  }
}
