import 'dart:async';

import 'package:flutter/cupertino.dart';

class ProfileProvider extends ChangeNotifier{
  int _seconds = 10;
  Timer? _timer;

  int get seconds => _seconds;

  void startCountdown() {
    _seconds = 10; // Đặt lại số giây
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        _seconds--;
        notifyListeners(); // Cập nhật UI
      } else {
        _timer?.cancel();
        notifyListeners(); // Thông báo khi đếm ngược kết thúc
      }
    });
  }

  void stopCountdown() {
    _timer?.cancel();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}