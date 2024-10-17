import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import '../../utils/app_styles.dart';
import 'custom_countdown.dart';

class CustomDialog extends StatelessWidget {
  final String title;
  final DialogType type;
  final String description;
  final bool enableCountdown;
  final int? countdownDuration;
  final bool isReverse;
  final Future<void> Function() countdownAction ;
  final String? cancelText;
  final String? okText;
  final VoidCallback? onCancel;
  static Future<void> _doNothing() async {}


  const CustomDialog({
    Key? key,
    required this.title,
    this.type = DialogType.info,
    required this.description,
    required this.enableCountdown,
    this.countdownDuration,
    this.countdownAction = _doNothing,
    this.isReverse = true,
    this.cancelText,
    this.okText,
    this.onCancel,
  }) : super(key: key);

  void showAwesomeDialog(BuildContext context) {
    AwesomeDialog(
      context: context,
      dialogType: type,
      dialogBackgroundColor: Styles.bgColor,
      animType: AnimType.bottomSlide,
      title: title,
      titleTextStyle: Styles.heading3.copyWith(fontWeight: FontWeight.w700),
      body: Column(
        children: [
          Text(
            title,
            style: Styles.heading3.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: Styles.heading4.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          if (enableCountdown && countdownDuration != null) ...[
            const SizedBox(height: 5),
            CustomCountdownWidget(
              isReverse: isReverse,
              duration: countdownDuration!,
              size: MediaQuery.of(context).size,
              action: countdownAction,
            ),
          ],
        ],
      ),
      descTextStyle: Styles.heading4.copyWith(fontWeight: FontWeight.w700),
      btnCancelColor: Styles.text2Color,
      btnCancelText: cancelText ?? 'Cancel',
      btnCancelOnPress: onCancel ?? () {},
      btnOkColor: Styles.text3Color,
      btnOkText: okText ?? 'Ok',
      btnOkOnPress: countdownAction,
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    return Container(); // Placeholder, since AwesomeDialog handles showing the dialog
  }
}
