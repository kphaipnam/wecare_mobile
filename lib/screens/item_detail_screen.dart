import 'package:exe201/providers/detail_provider.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../utils/app_styles.dart'; // for spacing

class ItemDetailScreen extends StatefulWidget {
  const ItemDetailScreen({Key? key}) : super(key: key);

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    final description =
        'dsdasdsa ddsdasds addsdasd saddsdasds addsdasdsad \n dsdasdsad dsdasdsadd sdasdsa ddsdasdsadds dasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsaddsdasdsad';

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
                IconButton(
                  icon: Icon(Icons.favorite_border),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.share),
                  onPressed: () {},
                ),
              ],
            )
          ],
        ),
      ),

      // The main content of the screen with scrolling enabled
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Consumer<DetailProvider>(
              builder: (context, detailProvider, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Gout Special', style: Styles.heading2),
                Text('No Lactose', style: Styles.heading2),
                SizedBox(
                  width: size.width * 0.7,
                  child: Divider(
                    height: 2,
                    color: Styles.text3Color,
                    thickness: 3,
                  ),
                ),
                Gap(10),
                // Buttons Row
                Row(
                  children: [
                    _buildFilterButton('Diet person'),
                    Gap(8),
                    _buildFilterButton('less protein'),
                  ],
                ),
                Gap(20),

                // Main Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/card_0.png', // Replace with actual image asset
                    width: size.width,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                Gap(20),

                // Nutrient Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNutrientCard('Protein', '10'),
                    _buildNutrientCard('Starch', '30'),
                    _buildNutrientCard('Minerals', '40'),
                    _buildNutrientCard('Fat', '20'),
                  ],
                ),
                Gap(20),
                RichText(
                  text: TextSpan(
                    text: detailProvider.isExtended
                        ? description
                        : description.substring(0, 70) + '...',
                    style: Styles.normal.copyWith(
                        color: Colors.black,
                        letterSpacing: 1,
                        wordSpacing: 1), // Adjust text style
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
                            style: Styles.normal.copyWith(
                                color: Styles.text3Color), // Customize style
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(20),
              ],
            );
          }),
        ),
      ),

      // Save button stays at the bottom of the screen
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {},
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

  // Nutrient Card Widget
  Widget _buildNutrientCard(String title, String value) {
    final size = AppLayout.getSize(context);
    return Stack(alignment: Alignment.center, children: [
      Flexible(
          child: Image.asset(
        'assets/icons/dish_infor.png',
        width: size.width * 0.18,
      )),
      Column(
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          Gap(5),
          Stack(
            alignment: Alignment.center,
            children: [
              Text(
                value,
                style: Styles.normal.copyWith(color: Colors.black),
              ),
              CircularProgressIndicator(
                value: double.parse(value) / 100,
                backgroundColor: Colors.green[100],
                color: Styles.text3Color,
                strokeWidth: 6.0,
              ),
            ],
          ),
        ],
      )
    ]);
  }

  // Filter Button Widget
  Widget _buildFilterButton(String label) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 20),
        side: BorderSide(color: Styles.text2Color, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(label,
          style: Styles.normal
              .copyWith(color: Colors.black, fontWeight: FontWeight.w700)),
    );
  }
}
