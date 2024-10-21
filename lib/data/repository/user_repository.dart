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

  Future<Response> register(Map<String, dynamic> data) async {
    // print(data.toString());
    return await apiClient.postData('${AppConstants.POST_REGISTER}', data,
        skipTokenCheck: true);
  }

  Future<Response> udpate(Map<String, dynamic> data) async {
    return await apiClient.putData('${AppConstants.PUT_UPDATE}', data,
        skipTokenCheck: false);
  }

  Future<Response> udpateDiseaseType(Map<String, dynamic> data, String id) async {
    return await apiClient.putData('${AppConstants.PUT_UPDATEDISEASETYPE}/$id', data,
        skipTokenCheck: false);
  }

  Future<Response> getUserByID(String id) async {
    return await apiClient.getData('${AppConstants.GET_USERINFOR}/${id}',
        skipTokenCheck: false);
  }
}
