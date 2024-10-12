import 'package:exe201/data/repository/menu_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../models/menu_model.dart';
import '../models/menu_pagination.dart';

class MenusController extends GetxController {
  final MenuRepository menuRepo;
  MenusController({required this.menuRepo});
  bool _isLoading = false;
  bool get isLoading => _isLoading;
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
      update();
      _menuList.clear();
      // print(body);
      Response re = await menuRepo.getMenuByPagination(body: body);
      print('Menu fetch: ${re.body}');
      if (re.statusCode == 200 && re.body != null) {
        final Map<String, dynamic> responseData = re.body;
        _menuPagination = MenuPagination.fromJson(responseData);
        final List<dynamic> menuJson = responseData['results'];
        _menuList = menuJson.map((json) => MenuModel.fromJson(json)).toList();
        // print(menuList);
        _isLoading = false;
        update();
      }
      _isLoading = false;
      update();
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.TOP, margin: EdgeInsets.all(12));
    }
  }
}
