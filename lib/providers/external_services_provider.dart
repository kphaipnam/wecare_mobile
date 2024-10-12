import 'package:exe201/widgets/others/custom_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ExternalProvider extends ChangeNotifier{

  ///Remember add app to manifest of android and íos before using
  Future<void> openBrowser(String _BrowserLink) async {
    if (await canLaunchUrlString(_BrowserLink)) {
      await launchUrlString(_BrowserLink, mode: LaunchMode.externalApplication);
    } else {
      showCustomTopSnackbar(title: 'Có lỗi xảy ra', content: 'Không thể mở liên kết này được!');
    }
  }
  Future<void> openContactAppWithPhoneNumber(String contactUri) async {
    if (await canLaunchUrlString(contactUri)) {
      await launchUrlString(contactUri, mode: LaunchMode.externalApplication);
    } else {
      showCustomTopSnackbar(title: 'Có lỗi xảy ra', content: 'Không thể tìm số điện thoại này trên zalo: ${contactUri}!');
    }
  }


}