import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( body:  Container( decoration: BoxDecoration(
      color: Colors.white
    ), child: Column(
      children: [
        Row(
          children: [
            // DecorationImage(image: AssetImage('assets/images/Ava.jpg'))
            // Image.asset('assets/images/Ava.jpg'),
          ],
        ),
        Text(""),
        Text(""),
        Column(
          children: [
            Text(''),
            Image.asset('assets/icons/Group 36263.svg')
          ],
        )
      ],
    )));
  }
}
