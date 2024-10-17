import 'package:flutter/cupertino.dart';

class HomeProvider extends ChangeNotifier {
  int _isDisease = 3;
  int get isDisease => _isDisease;
  int _isDefaultDisease = 4;
  int get isDefaultDisease => _isDefaultDisease;

  void updateDisease(int i) {
    _isDisease = i;
    print('BỆNH: ${_isDisease}');
    notifyListeners();
  }

  void updateDeffaultDisease(int i) {
    _isDefaultDisease = i;
    print('BỆNH MẶC ĐỊNH:${_isDefaultDisease}');
    notifyListeners();
  }
}
