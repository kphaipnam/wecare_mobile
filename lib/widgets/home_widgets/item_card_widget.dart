import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../utils/app_styles.dart';

class SuggestedMenuItem extends StatelessWidget {
  final int index;

  SuggestedMenuItem({required this.index});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Styles.cardColor,
            ),
            child: Container(
                margin: EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Image.asset(
                        'assets/images/card_preview.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Styles.text3Color)),
                          child: Text('Cá hồi ....', style: Styles.normal.copyWith(fontWeight: FontWeight.bold, color: Colors.black)),
                        ),
                        Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                          Text('200', style: Styles.normal.copyWith(
                            color: Styles.text2Color
                          )),
                            IconButton(onPressed: (){}, icon: FaIcon(FontAwesomeIcons.heart,color: Styles.text3Color,)),
                          ]
                        )
                      ],
                    )
                  ],
                ))));
  }
}
