import 'package:exe201/data/repository/diet_plan_repository.dart';
import 'package:exe201/models/menu_diet_plan_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';

import '../models/diet_plan_model.dart';
import '../widgets/others/custom_snackbar.dart';

class DietPlanController extends GetxController {
  final box = GetStorage();
  final DietPlanRepository dietPlanRepo;

  DietPlanController({
    required this.dietPlanRepo,
  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<DietPlanModel>? _planList;
  List<DietPlanModel>? get planList => _planList;
  Future<void> createDietPlan() async {
    final dietPlan = DietPlanModel(
      userId: box.read('user_id'),
      dateAssigned: '2024-10-16',
      period: 'daily',
      status: 0,
    );
    final data = dietPlan.toJsonAdd();
    print(data.toString());
    Response re = await dietPlanRepo.addDietPlan(data);
    if (re.statusCode == 200) {
      ('Thành công', 'Đã tạo danh sách yêu thích thành công',
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
      update();
      return;
    }
    print(re.bodyString);
    showCustomTopSnackbar(title: 'Danh sách yêu thích',content: 'Danh sách đã tồn tại, cập nhật menu này vào danh sách');
  }

  Future<void> getDietPlan() async {
    try {
      _isLoading = true;
      update();

      String? userId = box.read('user_id');
      if (userId == null) {
        Get.snackbar(
          'Error',
          'User ID not found',
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(12),
        );
        _isLoading = false;
        update();
        return;
      }

      // Fetch and map
      Response re = await dietPlanRepo.getDietPlanByUserId(userId);
      print(re.bodyString);
      if (re.statusCode == 200 && re.body != null) {
        final Map<String, dynamic> responseData = re.body;
        final List<dynamic> planJson = responseData['results'];
        _planList = planJson
            .map((json) => DietPlanModel.fromJson(json))
            .toList()
            .cast<DietPlanModel>();
        // // print(_healthMetricList![0].id);
      } else {
        Get.snackbar(
          'Error',
          'Failed to load health metrics',
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(12),
        );
      }
    } catch (e) {
      print(e.toString());
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(12),
      );
    } finally {
      _isLoading = false;
      update();
    }
  }

  Future<void> updateDietPlan({required String menuID, required String dietId}) async {
    _isLoading = true;
    update();

    var data = MenuDietPlanModel(
      menuId: menuID,
      dietPlanId: dietId
    );
    print(data.toString());
    Response re = await dietPlanRepo.updateMenuToDietPlan(data.toJson());
    print(re.status);
    if (re.statusCode == 200 && re.body['isSuccess'] == true ) {
      showCustomTopSnackbar(
          title: 'Thành công', content: 'Đã cập nhật hồ sơ yêu thích thành công ');
      update();
      return;
    }
    print(re.status);
    print(re.bodyString);
    Get.snackbar('Error', re.toString(),
        snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
    _isLoading = false;
    update();
  }
}
