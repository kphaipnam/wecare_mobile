import 'package:exe201/data/repository/menu_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../models/menu_model.dart';
import '../models/menu_pagination.dart';

class MenusController extends GetxController {
  final MenuRepository menuRepo;
  MenusController({required this.menuRepo});
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _isLasted = false;
  bool get isLasted => _isLasted;
  bool _isPremium = false;
  bool get isPremium => _isPremium;
  List<MenuModel> _menuList = [];
  List<MenuModel> get menuList => _menuList;
  MenuPagination? _menuPagination;
  MenuPagination? get menuPagination => _menuPagination;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> getMenuWithPagination(Map<String, dynamic> body) async {
    try {
      _isLoading = true;
      _isLasted = false;
      _isPremium = false;

      update();
      _menuList.clear();
      // // // print(body);
      Response re = await menuRepo.getMenuByPagination(body: body);
      // // print('Menu fetch: ${re.body}');
      if (re.statusCode == 200 && re.body != null) {
        final Map<String, dynamic> responseData = re.body;
        _menuPagination = MenuPagination.fromJson(responseData);
        final List<dynamic> menuJson = responseData['results'];
        _menuList = menuJson.map((json) => MenuModel.fromJson(json)).toList();
        // // print(menuList);
        _isLoading = false;
        update();
      }
      _isLoading = false;
      update();
    } catch (e) {
      // // print(e.toString());
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
    }
  }

  Future<void> getLastedMenus() async {
    try {
      _isLoading = true;
      _isLasted = true;
      _isPremium = false;

      update();
      _menuList.clear();
      // // // print(body);
      Response re = await menuRepo.getLastedMenus();
      // // print('Menu fetch: ${re.body}');
      if (re.statusCode == 200 && re.body != null) {
        final List<dynamic> responseData = re.body;
        _menuList =
            responseData.map((json) => MenuModel.fromJson(json)).toList();
        // // print(menuList);
        _isLoading = false;
        update();
      }
      _isLoading = false;
      update();
    } catch (e) {
      // // print(e.toString());
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
    }
  }

  Future<void> getHealthMetricMenu() async {
    try {
      _isLoading = true;
      _isLasted = false;
      _isPremium = true;
      update(); // Update UI to reflect loading state

      _menuList.clear();

      // Make the API call
      Response re =
          await menuRepo.getHealthMetricMenus(GetStorage().read('user_id'));

      if (re.statusCode == 200 && re.body != null) {
        final List<dynamic> responseData =
            re.body['results']; // Extract 'results' key

        // Map the data to your MenuModel
        _menuList =
            responseData.map((json) => MenuModel.fromJson(json)).toList();
      }

      // Set loading to false
      _isLoading = false;
      update(); // Update UI after loading and parsing
    } catch (e) {
      // Error handling with snackbar
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.TOP,
        margin: EdgeInsets.all(12),
      );

      // Ensure loading is reset even after an error
      _isLoading = false;
      update();
    }
  }

  Future<MenuModel?> getMenuById(String id) async {
    try {
      _isLoading = true;
      update();
      Response re = await menuRepo.getMenuByID(id);

      if (re.statusCode == 200 && re.body != null) {
        final Map<String, dynamic> responseData =
            re.body['result'];
        MenuModel menu =
            MenuModel.fromJson(responseData);
        print("API Response: ${re.body}");

        return menu;
      }
      return null;
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.TOP,
        margin: EdgeInsets.all(12),
      );
      _isLoading = false;
      update();
      return null;
    } finally {
      _isLoading = false;
      update();
    }
  }
}
