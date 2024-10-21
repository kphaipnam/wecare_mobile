import 'package:exe201/data/api/api_client.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../utils/app_constants.dart';

class MenuRepository extends GetxService {
  final ApiClient apiClient;
  MenuRepository({required this.apiClient});

  Future<Response> getMenuByPagination({Map<String, dynamic>? body}) async {
    try {
      String uri = '${AppConstants.GET_MENU_PAGINATION}';
      return await apiClient.postData(uri, body, skipTokenCheck: false);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error fetching data');
    }
  }

  Future<Response> getLastedMenus({Map<String, dynamic>? body}) async {
    try {
      String uri = '${AppConstants.GET_LASTED_MENU}';
      return await apiClient.getData(uri);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error fetching data');
    }
  }

  Future<Response> getHealthMetricMenus(String id) async {
    try {
      String uri = '${AppConstants.GET_HEALTHMETRIC_PREMIUM}/${id}';
      return await apiClient.getData(uri);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error fetching data');
    }
  }

  Future<Response> getMenuByID(String id) async {
    try {
      String uri = '${AppConstants.GET_MENU_BY_ID}/${id}';
      return await apiClient.getData(uri);
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          margin: EdgeInsets.all(12), snackPosition: SnackPosition.TOP);
      return Response(statusCode: 500, statusText: 'Error fetching data');
    }
  }
}
