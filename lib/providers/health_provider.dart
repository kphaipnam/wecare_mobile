import 'package:flutter/cupertino.dart';

class HealthProvider extends ChangeNotifier {
  int _page =0;
  int get page => _page;

  void setPage(int page){
    _page = page;
    notifyListeners();
  }
  String? validateBloodPressure(String value) {
    if (value.isEmpty) {
      return 'Nhập đầy đủ huyết áp tâm thu và tâm trương giúp wecare nha!';
    }
    if (!!RegExp(r'^\d+-\d+$').hasMatch(value)) {
      return 'Huyến áp tâm thu / huyết áp tâm trương';
    }
    return null;
  }
}