import 'package:exe201/data/api/api_client.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../utils/app_constants.dart';

class HealthMetricRepository extends GetxService {
  ApiClient apiClient;
  HealthMetricRepository({required this.apiClient});

  Future<Response> getHealthMetricByUserID(String id) async {
    try {
      String uri = '${AppConstants.GET_HEALTHMETRIC}?userId=$id';
      return await apiClient.getData(uri, skipTokenCheck: true);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error fetching data');
    }
  }
}
