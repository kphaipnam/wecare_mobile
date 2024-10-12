import 'package:exe201/screens/welcome_screen.dart';
import 'package:exe201/widgets/welcome_widgets/welcome_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../utils/app_layouts.dart';
import '../utils/app_styles.dart';

class UserProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _modalShown = false;
  bool get modalShown => _modalShown;
  String? _id = '';
  String? get id => _id;
  String? _token = '';
  String? get token => _token;
  DateTime? _ex;
  DateTime? get ex => _ex;
  int? _role = null;
  int? get role => _role;
  final box = GetStorage();
  UserProvider() {
    setTokenDefault();
    if(isTokenExpired()){
      removeToken();
    };
  }

  void setLoading(bool n) {
    _isLoading = n;
    notifyListeners();
  }

  bool isTokenExpired() {
    String? expiryString = box.read('token_expiry');
    if (expiryString == null) return true;
    DateTime expiryDate = DateTime.parse(expiryString);
    return DateTime.now().isAfter(expiryDate);
  }

  void removeToken() {
    box.remove('token');
    _token = '';
    box.remove('token_expiry');
    _ex = null;
    box.remove('role');
    _role = null;
    box.remove('user_id');
    _id = '';
    notifyListeners();
  }

  void setTokenDefault() {
    _token = box.read('token');
    final expiryString = box.read('token_expiry');
    _ex = expiryString != null ? DateTime.parse(expiryString) : null;
    _role = box.read('role');
    _id = box.read('user_id');
    notifyListeners();
  }

  void setToken(String? token, DateTime? ex, int? role, String? userID) {
    box.write('user_id', userID);
    _id = userID;
    box.write('token', token);
    _token = token;
    box.write('token_expiry', ex?.toIso8601String());
    _ex = ex;
    box.write('role', role);
    _role = role;
    notifyListeners();
  }


  void showWelcomeModal(BuildContext context) {
    _modalShown = true;
    final size = AppLayout.getSize(context);
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom * 0.2),
                child: Container(
                  height: size.height * 0.5,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(5),
                          topRight: Radius.circular(5))),
                  child: WelcomeWidget(),
                )));
      },
    );
// showDialog(
//   context: context,
//   barrierDismissible: false, // Similar to isDismissible
//   builder: (BuildContext context) {
//     return AlertDialog(
//       contentPadding: EdgeInsets.zero, // Remove default padding
//       content: LoginForm(),
//     );
//   },
// );
  }
}
