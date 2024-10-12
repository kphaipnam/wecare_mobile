import 'package:flutter/cupertino.dart';

class DetailProvider extends ChangeNotifier{
  bool _isExtended = false;
  bool get isExtended =>_isExtended;

  void setExpand (bool status){
    _isExtended = status;
    notifyListeners();
  }
}