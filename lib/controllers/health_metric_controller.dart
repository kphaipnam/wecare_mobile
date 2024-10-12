import 'package:exe201/data/repository/health_metric_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../models/health_metric_model.dart';
import '../providers/health_provider.dart';
import '../providers/user_provider.dart';

class HealthMetricController extends GetxController {
  HealthMetricRepository? healthMetricRepo;
  HealthProvider? healthPro;
  final GetStorage _storage = GetStorage();
  List<HealthMetricModel> _healthMetricList = [];
  List<HealthMetricModel> get healthMetricList => _healthMetricList;
  HealthMetricController(
      {required this.healthMetricRepo, required this.healthPro});
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> getHealthMetric() async {
    try {
      _isLoading = true;
      update();
      _healthMetricList.clear();

      ///Double check userid
      String? userId = _storage.read('userId');
      if (userId == null) {
        Get.snackbar('Error', 'User ID not found',
            snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
        _isLoading = false;
        update();
        return;
      }

      ///Fetch and map
      Response re = await healthMetricRepo!
          .getHealthMetricByUserID(_storage.read('userId'));
      if (re.statusCode == 200 && re.body != null) {
        final Map<String, dynamic> responseData = re.body;
        final List<dynamic> metricJson = responseData['results'];
        _healthMetricList =
            metricJson.map((json) => HealthMetricModel.fromJson(json)).toList();
      }
      _isLoading = false;
      update();
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
    }
  }

  ///Template
  // Future<void> getHealthMetric()async {
  //   try{
  //     _isLoading = true;
  //     update();
  //
  //     _isLoading = false;
  //     update();
  //   }catch(e){
  //     Get.snackbar('Error', e.toString(),
  //         snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
  //   }
  // }
}
