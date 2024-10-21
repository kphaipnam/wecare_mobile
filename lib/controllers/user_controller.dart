import 'package:exe201/data/repository/user_repository.dart';
import 'package:exe201/providers/user_provider.dart';
import 'package:exe201/widgets/others/custom_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import '../models/login_model.dart';
import '../models/user_model.dart';

class UserController extends GetxController {
  UserProvider userPro;
  UserRepository userRe;

  UserController({required this.userPro, required this.userRe});
  final box = GetStorage();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  UserModel? _userInfor;
  UserModel? get userInfor => _userInfor;

  void onInit() {
    // getUserByID(box.read('user_id'));
  }

  Future<void> login({required LoginModel data}) async {
    _isLoading = true;
    update();
    print(data.toJson());
    Response re = await userRe.login(data.toJson());
    // // print(re.body);
    try {
      if (re.statusCode == 200 && re.body['result'] != null) {
        var responseData = re.body['result'];
        String? id = responseData['id'];
        String? token = re.body['token'];
        int? role = responseData['userRole'];
        DateTime expiryDate =
            DateFormat('MM/dd/yyyy h:mm:ss a').parse(re.body['expiration']);
        userPro.setToken(token, expiryDate, role, id);
        // // print('token: ${token}');
        Get.offAllNamed('/navigation');
        await Future.delayed(Duration(seconds: 1));
        showCustomTopSnackbar(
            title: 'Xin chào bạn ${responseData['fullName']}',
            content: 'Ngày hôm nay của bạn như thế nào');
      }
      if (re.statusCode == 200 && re.body['result'] == null) {
        showCustomTopSnackbar(
            title: 'Có lỗi xảy ra',
            content:
                'Kiểm tra lại email, username hoặc password giúp bọn mình nhé');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      // // print(e.toString());
    }
    _isLoading = false;
    update();
  }

  Future<void> register({required UserModel data}) async {
    _isLoading = true;
    update();
    // // print(data.toString());

    Response re = await userRe.register(data.toJsonAdd());
    // // print(re.body);

    try {
      if (re.statusCode == 200 && re.body['result'] != null) {
        var data = re.body['result'];
        UserModel user = UserModel.fromJson(data);

        Get.offAllNamed('/');
        showCustomTopSnackbar(
            title: 'Chào mừng bạn ${user.fullName}',
            content: 'Bạn đã đăng ký thành công, hãy đăng nhập lại nhé!');
      }
      if (re.statusCode == 200 &&
          re.body['result'] == null &&
          re.body['isSuccess'] == false &&
          re.body['message'] == 'Data was exist') {
        showCustomTopSnackbar(
            title: 'Có lỗi xảy ra', content: 'Tài khoản đã được đăng kí.');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      // // print(e.toString());
    }

    _isLoading = false;
    update();
  }

  Future<void> updateUser({required UserModel data}) async {
    _isLoading = true;
    update();
    print(data.toString());

    Response re = await userRe.udpate(data.toJsonUpdate());
    print(re.body);

    try {
      if (re.statusCode == 200 && re.body['result'] != null) {
        _isLoading = false;
        update();
        return;
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      // // print(e.toString());
    }

    _isLoading = false;
    update();
  }
  Future<void> updateDiseaseType({required UserModel data}) async {
    _isLoading = true;
    update();
    print(data.toString());

    Response re = await userRe.udpateDiseaseType(data.toJsonUpdateDisease(), box.read('user_id'));
    print(re.body);

    try {
      if (re.statusCode == 200 && re.body['isSuccess'] == true) {
        showCustomTopSnackbar(title: 'Cập nhật thành công', content: 'Đã chuyển người dùng sang ${data.diseaseType}');
        _isLoading = false;
        Get.offAllNamed('/navigation');
        update();
        return;
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      // // print(e.toString());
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
        update();
        print('User: ${userInfor}');
        return user;
      } else {
        // // print('User Lỗi:${re.statusCode} ');
        showCustomTopSnackbar(
            title: 'Error',
            content:
                'Có lỗi xảy ra trong khi lấy dữ liệu, bạn kiểm tra lại mạng dữ liệu giúp chúng mình');
        return null;
      }
    } catch (e) {
      // // print('User Lỗi: ${e.toString()}');
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      return null;
    }
  }
}
