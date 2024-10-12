import 'package:exe201/data/repository/user_repository.dart';
import 'package:exe201/providers/user_provider.dart';
import 'package:exe201/widgets/others/custom_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/login_model.dart';
import '../models/user_model.dart';

class UserController extends GetxController {
  UserProvider userPro;
  UserRepository userRe;

  UserController({required this.userPro, required this.userRe});

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  UserModel? _userInfor;
  UserModel? get userInfor => _userInfor;

  Future<void> login({required LoginModel data}) async {
    _isLoading = true;
    update();
    print(data);
    Response re = await userRe.login(data.toJson());
    print(re.body);
    try {
      if (re.statusCode == 200) {
        var responseData = re.body['result'];
        String? id = responseData['id'];
        String? token = re.body['token'];
        int? role = responseData['userRole'];
        DateTime expiryDate =
            DateFormat('MM/dd/yyyy h:mm:ss a').parse(re.body['expiration']);
        userPro.setToken(token, expiryDate, role, id);
        print('token: ${token}');
        Get.offAllNamed('/navigation');
        await Future.delayed(Duration(seconds: 1));
        showCustomTopSnackbar(
            title: 'Xin chào bạn ${responseData['fullName']}',
            content: 'Ngày hôm nay của bạn như thế nào');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      print(e.toString());
    }
    _isLoading = false;
    update();
  }

  Future<UserModel?> getUserByID(String id) async {
    try {
      Response re = await userRe.getUserByID(id);
      if (re.statusCode == 200) {
        var responseData = re.body['result'];
        UserModel user = UserModel.fromJson(responseData);
        _userInfor = user;
        print(userInfor);
        return user;
      } else {
        showCustomTopSnackbar(
            title: 'Error',
            content:
                'Có lỗi xảy ra trong khi lấy dữ liệu, bạn kiểm tra lại mạng dữ liệu giúp chúng mình');
        return null;
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      return null;
    }
  }
}
