import 'package:exe201/data/repository/health_metric_repository.dart';
import 'package:exe201/widgets/others/custom_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../models/health_metric_model.dart';
import '../providers/health_provider.dart';
import '../providers/user_provider.dart';

class HealthMetricController extends GetxController {
  final box = GetStorage();
  final HealthMetricRepository healthMetricRepo;
  final HealthProvider healthPro;

  HealthMetricController({
    required this.healthMetricRepo,
    required this.healthPro,
  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final GetStorage _storage = GetStorage();
  List<HealthMetricModel>? _healthMetricList;
  List<HealthMetricModel>? get healthMetricList => _healthMetricList;

  Future<void> getHealthMetric() async {
    try {
      _isLoading = true;
      update();

      // Double check user ID
      String? userId = _storage.read('user_id');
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
      Response re = await healthMetricRepo.getHealthMetricByUserID(userId);
      print(re.bodyString);
      if (re.statusCode == 200 && re.body != null) {
        final Map<String, dynamic> responseData = re.body;
        final List<dynamic> metricJson = responseData['results'];
        _healthMetricList = metricJson
            .map((json) => HealthMetricModel.fromJson(json))
            .toList()
            .cast<HealthMetricModel>();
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

  Future<void> createHealthMetric() async {
    final data = {
      "userId": box.read('user_id'),
    };
    print(data.toString());
    Response re = await healthMetricRepo.createHealthMetricByUserID(data);
    if (re.statusCode == 200) {
      showCustomTopSnackbar(title: 'Thành công', content: 'Đã tạo hồ sơ thành công ');

      update();
      return;
    }
    showCustomTopSnackbar(title: 'Hồ sơ sức khỏe', content: 'Hồ sơ đã tồn tại, bạn cập nhật thông tin giúp wecare nhé');

  }

  Future<void> updateHealthMetric({required Map<String, dynamic> data}) async {
    print(data.toString());
    Response re = await healthMetricRepo.updateHealthMetricByUserID(data);
    print(re.status);
    if (re.statusCode == 200) {
      showCustomTopSnackbar(title: 'Thành công', content: 'Đã cập nhật hồ sơ thành công ');
      update();
      return;
    }
    print(re.body);
    Get.snackbar('Error', re.toString(),
        snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
  }
}
