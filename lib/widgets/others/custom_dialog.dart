import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../../providers/profile_provider.dart';
import '../../utils/app_styles.dart';


  void showCountdownDialog(BuildContext context) {
    final countdownProvider = Provider.of<ProfileProvider>(context, listen: false);

    // Hiển thị dialog với flutter_smart_dialog
    SmartDialog.show(
      alignment: Alignment.center,
      builder: (_) {
        return Consumer<ProfileProvider>(
          builder: (context, provider, child) {
            return Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Ở lại với chúng mình đi mà!',
                    style: Styles.heading3,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Tự động đăng xuất sau ${provider.seconds} giây',
                    style: Styles.normal2,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      SmartDialog.dismiss();
                      provider.stopCountdown();
                    },
                    child: Text('Tôi muốn đăng xuất'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    Provider.of<ProfileProvider>(context, listen: true).addListener(() {
      if (countdownProvider.seconds == 0) {
        SmartDialog.dismiss();
      }
    });
  }
