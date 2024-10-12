import 'package:exe201/data/api/api_client.dart';
import 'package:get/get.dart';

import '../../utils/app_constants.dart';

class UserRepository extends GetxService {
  ApiClient apiClient;
  UserRepository({required this.apiClient});

  Future<Response> login(Map<String, dynamic> data) async {
    return await apiClient.postData('${AppConstants.POST_LOGIN}', data,
        skipTokenCheck: true);
  }

  Future<Response> getUserByID(String id) async {
    return await apiClient.getData('${AppConstants.POST_LOGIN}?id=${id}',
        skipTokenCheck: false);
  }
}
