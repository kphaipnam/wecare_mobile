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
    return Container( child: Row(
      children: [
        Column(
          children: [
            Image.asset('assets/images/Ava.jpg'),
          ],
        ),
        Text(""),
        Text(""),
        TextFormField(

        ),
        TextFormField(

        ),
        Row(
          children: [
            Text(''),
            Icon(Icons.account_circle_sharp)
          ],
        )
      ],
    ));
  }
}
