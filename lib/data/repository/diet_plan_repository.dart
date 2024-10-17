import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';

import '../../utils/app_constants.dart';
import '../api/api_client.dart';

class DietPlanRepository extends GetxService {
  ApiClient apiClient;
  DietPlanRepository({required this.apiClient});

  Future<Response> addDietPlan(Map<String, dynamic> data) async {

    try {
      print('Resquest: ${data.toString()}');

      String uri = '${AppConstants.POST_DIETPLAN}';
      return await apiClient.postData(uri, data, skipTokenCheck: false);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error add data');
    }
  }
  Future<Response> updateMenuToDietPlan(Map<String, dynamic> data) async {
    try {
      print('Resquest: ${data.toString()}');
      String uri = '${AppConstants.POST_MENUDIETPLAN}';
      return await apiClient.postData(uri, data, skipTokenCheck: false);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error edit data');
    }
  }
  Future<Response> getDietPlanByUserId(String id) async {
    try {
      String uri = '${AppConstants.GET_DIETPLAN}/$id';
      return await apiClient.getData(uri, skipTokenCheck: false);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error fetching data');
    }
  }

}
