
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

import '../data/api/api_client.dart';

Future<void> inti() async {
  await GetStorage.init();
}
