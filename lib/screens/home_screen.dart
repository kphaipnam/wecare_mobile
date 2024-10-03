import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/custom_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../utils/app_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    final usableHeight = AppLayout.getUsableHeight(context);
    return Scaffold(
      backgroundColor: Styles.bgColor,
      appBar: AppBar(
        toolbarHeight: usableHeight * 0.08,
        backgroundColor: Colors.white,
        title: Container(
          margin: EdgeInsets.only(bottom: 10, left: 10, right: 10, top: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset('assets/images/wecare_512.png', height: 74),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: SvgPicture.asset('assets/icons/Bell_pin_fill.svg'),
                    onPressed: () {},
                  ),
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/icons/profile.png'),
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(color: Styles.bgColor),
        margin: EdgeInsets.only(top: 10, right: 30, left: 30),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                textAlign: TextAlign.left,
                text: TextSpan(children: [
                  TextSpan(
                      text: 'Khám phá',
                      style: Styles.heading1
                          .copyWith(fontWeight: FontWeight.w100)),
                  TextSpan(text: '\nthực đơn', style: Styles.heading1)
                ]),
              ),
              SizedBox(height: 16),
              // Search Bar
              Row(
                children: [
                  Flexible(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 8),
                          Flexible(
                            child: TextField(
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Tìm kiếm menu tại đây!",
                              ),
                            ),
                          ),
                          Icon(Icons.clear, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  Gap(size.width * 0.01),
                  IconButton(
                      onPressed: () => showCustomTopSnackbar(
                          title: 'Xin lỗi',
                          content: 'Tính năng này hiện vẫn chưa phát triển,'),
                      icon: SvgPicture.asset('assets/icons/Chat_fill.svg'))
                ],
              ),
              // Popular Section
              Text(
                'Phổ biến',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                physics: NeverScrollableScrollPhysics(),
                children: List.generate(3, (index) {
                  return _buildPopularMenuItem(index);
                }),
              ),
              SizedBox(height: 24),
              // Suggested Section
              Text(
                'Gợi ý thực đơn',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                physics: NeverScrollableScrollPhysics(),
                children: List.generate(4, (index) {
                  return _buildSuggestedMenuItem(index);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPopularMenuItem(int index) {
    // Placeholder widget for popular menu items
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
        image: DecorationImage(
          image: AssetImage('assets/icons/profile.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Bệnh ${index == 0 ? "Gout" : index == 1 ? "tiểu đường" : "thịnh hành"}',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestedMenuItem(int index) {
    // Placeholder widget for suggested menu items
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
        image: DecorationImage(
          image: AssetImage('assets/icons/profile.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Bệnh gút', // Replace with appropriate text
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.favorite_border, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
