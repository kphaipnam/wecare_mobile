import 'package:exe201/data/api/api_client.dart';
import 'package:exe201/models/health_metric_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../utils/app_constants.dart';

class HealthMetricRepository extends GetxService {
  ApiClient apiClient;
  HealthMetricRepository({required this.apiClient});

  Future<Response> getHealthMetricByUserID(String id) async {
    try {
      String uri = '${AppConstants.GET_HEALTHMETRIC}?userId=$id';
      return await apiClient.getData(uri, skipTokenCheck: false);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error fetching data');
    }
  }

  Future<Response> createHealthMetricByUserID(Map<String, dynamic> data) async {
    try {
      String uri = '${AppConstants.POST_HEALTHMETRIC}';
      return await apiClient.postData(uri, data, skipTokenCheck: false);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error add data');
    }
  }

  Future<Response> updateHealthMetricByUserID(Map<String, dynamic> data) async {
    try {
      String uri = '${AppConstants.PUT_HEALTHMETRIC}';
      return await apiClient.putData(uri, data, skipTokenCheck: false);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error edit data');
    }
  }
}
