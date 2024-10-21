import 'package:exe201/models/menu_model.dart';
import 'package:exe201/providers/detail_provider.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart'; // Thêm import này

import '../controllers/diet_plan_controller.dart';
import '../controllers/user_controller.dart';
import '../utils/app_styles.dart'; // for spacing

class ItemDetailScreen extends StatefulWidget {
  const ItemDetailScreen({Key? key}) : super(key: key);

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  String? youtubeLink;
  late YoutubePlayerController _youtubeController;
  int totalNutrients = 0;


  @override
  void initState() {
    super.initState();
    _extractYouTubeLink();
  }

  void _extractYouTubeLink() {
    final arguments = Get.arguments;
    final MenuModel menu = arguments['selectedMenu'];

    final regex = RegExp(r'(https?://(www\.)?(youtube\.com|youtu\.be)[^\s]+)');
    final match = regex.firstMatch(menu.description!);

    if (match != null) {
      youtubeLink = match.group(0);
      print('YouTube Link: $youtubeLink');

      // Khởi tạo controller YouTube
      _youtubeController = YoutubePlayerController(
        initialVideoId: YoutubePlayer.convertUrlToId(youtubeLink!)!,
        flags: YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
        ),
      );
    } else {
      print('No YouTube link found in the description.');
    }

    // Gọi setState để cập nhật giao diện nếu tìm thấy link
    setState(() {});
  }

  @override
  void dispose() {
    _youtubeController.dispose(); // Giải phóng tài nguyên
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    final arguments = Get.arguments;
    final MenuModel menu = arguments['selectedMenu'];
    totalNutrients = (menu.totalProtein ?? 0) +
        (menu.totalCalories ?? 0) +
        (menu.totalCarbohydrates ?? 0) +
        (menu.totalFat ?? 0) +
        (menu.totalFiber ?? 0) +
        (menu.totalSugar ?? 0) +
        (menu.totalPurine ?? 0) +
        (menu.totalCholesterol ?? 0);
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Styles.bgColor,
        toolbarHeight: size.height * 0.1,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          verticalDirection: VerticalDirection.down,
          children: [
            IconButton(
              icon: Image.asset(
                'assets/icons/arrow_back.png',
                fit: BoxFit.fitHeight,
                height: size.height * 0.04,
              ),
              onPressed: () {
                Get.offAllNamed('/navigation');
              },
            ),
            Row(
              children: [
                _buildInfor(menu.suitableFor == 2
                    ? 'Gout & Tiểu đường'
                    : menu.suitableFor == 1
                    ? 'Gout'
                    : 'Tiểu đường'),
                IconButton(
                  icon: Icon(Icons.share),
                  onPressed: () {},
                ),
              ],
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Consumer<DetailProvider>(
              builder: (context, detailProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(menu.menuName ?? 'Error', style: Styles.heading2),
                    SizedBox(
                      width: size.width * 0.7,
                      child: Divider(
                        height: 2,
                        color: Styles.text3Color,
                        thickness: 3,
                      ),
                    ),
                    Gap(10),
                    AnimatedSizeAndFade(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          menu.imageUrl ?? 'null',
                          width: size.width,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                                child: Container(
                                  width: size.width,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(color: Styles.text3Color)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 70, horizontal: 50),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.error, color: Colors.red, size: 40),
                                        const SizedBox(height: 8),
                                        Center(
                                          child: Text(
                                              textAlign: TextAlign.center,
                                              'Lỗi khi tải hình ảnh hoặc không có hình ảnh để hiển thị',
                                              style: Styles.heading4),
                                        ),
                                      ],
                                    ),
                                  ),
                                ));
                          },
                        ),
                      ),
                    ),
                    Gap(20),

                    Row(
                      children: [
                        _buildInfor(menu.dietitian?.name ?? 'Null'),
                        Gap(8),
                        _buildInfor(menu.dietitian?.email ?? 'Null'),
                      ],
                    ),
                    Gap(20),

                    // Nutrient Section with AnimatedSizeAndFade for each card
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 8,
                          childAspectRatio: 0.6),
                      itemCount: 8,
                      itemBuilder: (context, index) {
                        final nutrients = [
                          {'label': 'Protein', 'value': menu.totalProtein ?? 0},
                          {'label': 'Calories', 'value': menu.totalCalories ?? 0},
                          {
                            'label': 'Carbohydrates',
                            'value': menu.totalCarbohydrates ?? 0
                          },
                          {'label': 'Fat', 'value': menu.totalFat ?? 0},
                          {'label': 'Fiber', 'value': menu.totalFiber ?? 0},
                          {'label': 'Sugar', 'value': menu.totalSugar ?? 0},
                          {'label': 'Sodium', 'value': menu.totalPurine ?? 0},
                          {
                            'label': 'Cholesterol',
                            'value': menu.totalCholesterol ?? 0
                          },
                        ];
                        double totalNutrients = nutrients.fold(0, (sum, nutrient) => sum + (nutrient['value'] as int));

                        // Tính tỷ lệ phần trăm cho từng giá trị
                        double percentageValue = (nutrients[index]['value'] as int) / totalNutrients * 100;
                        // AnimatedSizeAndFade applied to each nutrient card
                        return AnimatedSizeAndFade(
                          fadeDuration: Duration(milliseconds: 300),
                          sizeDuration: Duration(milliseconds: 300),
                          child: _buildNutrientCard(
                            context,
                            nutrients[index]['label'] as String,
                            nutrients[index]['value'] as int?,
                              percentageValue
                          ),
                        );
                      },
                    ),

                    Gap(20),

                    // Animated description with "See more" toggle
                    AnimatedSizeAndFade(
                      fadeDuration: Duration(milliseconds: 300),
                      sizeDuration: Duration(milliseconds: 300),
                      child: RichText(
                        text: TextSpan(
                          text: detailProvider.isExtended
                              ? menu.description!.replaceFirst('Cách nấu', '\nCách nấu').replaceFirst('https', '\n\nhttps')
                              : menu.description!.length > 100
                              ? '${menu.description!.substring(0, 100).replaceFirst('Cách nấu', '\nCách nấu')}...'
                              : menu.description!,
                          style: Styles.normal.copyWith(
                              color: Colors.black,
                              fontSize: 14,
                              height: 2,
                              // letterSpacing: 1,
                              wordSpacing: 1),
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.baseline,
                              baseline: TextBaseline.alphabetic,
                              child: GestureDetector(
                                onTap: () {
                                  detailProvider
                                      .setExpand(!detailProvider.isExtended);
                                },
                                child: Text(
                                  detailProvider.isExtended
                                      ? ' See less'
                                      : ' See more',
                                  style: Styles.normal
                                      .copyWith(color: Styles.text3Color),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gap(20),
                    if (youtubeLink != null)
                      Container(
                        decoration: BoxDecoration(
                          // borderRadius: BorderRadius.circular(0)
                        ),
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        child:ClipRRect(borderRadius: BorderRadius.circular(12), child: YoutubePlayer(
                          controller: _youtubeController,
                          showVideoProgressIndicator: true,
                          onReady: () {
                            _youtubeController.addListener(() {});
                          },
                        ),
                      ),)
                  ],
                );
              }),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () async {
            final dietPlanController = Get.find<DietPlanController>();
            await dietPlanController.createDietPlan();
            final userController = Get.find<UserController>();
            await userController.getUserByID(GetStorage().read('user_id'));
            await dietPlanController.updateDietPlan(
                menuID: menu!.id ?? '0',
                dietId: userController.userInfor?.dietPlans![0].id ?? '');

            // await dietPlanController.updateDietPlan(data: data);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Styles.text2Color,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          ),
          child: Text(
            'Save',
            style: Styles.heading4
                .copyWith(color: Styles.bgColor, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  Widget _buildNutrientCard(BuildContext context, String title, int? value, double percentage) {
    final size = AppLayout.getSize(context);
    // double percentage = totalNutrients > 0 ? (value ?? 0) / totalNutrients : 0;
    return Container(
      width: size.width * 0.2,
      margin: const EdgeInsets.all(8),
      child: GetBuilder<UserController>(builder: (userController) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              'assets/icons/dish_infor.png',
              width: size.width * 0.28,
              fit: BoxFit.cover,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: Styles.normal.copyWith(
                    fontSize: 10,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      percentage.toStringAsFixed(1) + '%',
                      style: Styles.normal.copyWith(color: Colors.black),
                    ),
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: CircularProgressIndicator(
                        value: percentage/100,
                        backgroundColor: Colors.green[100],
                        color: Styles.text3Color,
                        strokeWidth: 6.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        );
      }),
    );
  }

  Widget _buildInfor(String label) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 20),
        side: BorderSide(color: Styles.text2Color, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(
        label,
        style: Styles.normal
            .copyWith(color: Colors.black, fontWeight: FontWeight.w700),
      ),
    );
  }
}
