import 'package:flutter/material.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import '../../utils/app_styles.dart';

class CustomCountdownWidget extends StatelessWidget {
  final int duration;
  final bool isReverse;
  final Size size;
  final Future<void> Function() action;

  const CustomCountdownWidget({
    Key? key,
    required this.duration,
    required this.isReverse,
    required this.size,
    required this.action,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircularCountDownTimer(
      width: size.width * 0.2,
      height: size.height * 0.2,
      strokeWidth: 10,
      isReverse: isReverse,
      duration: duration,
      fillColor: Styles.cardColor,
      ringColor: Styles.text3Color,
      onComplete: () async {
        Navigator.of(context).pop();
        await action();
      },
    );
  }
}
