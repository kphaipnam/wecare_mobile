import 'package:flutter/material.dart';

class AppLayout {
  static getSize(BuildContext context) => MediaQuery.of(context).size;

  // Kích thước màn hình
  static double getScreenWidth(BuildContext context) => getSize(context).width;
  static double getScreenHeight(BuildContext context) => getSize(context).height;

  // Hướng màn hình
  static bool isLandscape(BuildContext context) => MediaQuery.of(context).orientation == Orientation.landscape;

  // Độ phân giải màn hình
  static double getPixelRatio(BuildContext context) => MediaQuery.of(context).devicePixelRatio;

  // Tính padding vs margin
  static double getPadding(BuildContext context, {double percentage = 0.05}) => getSize(context).width * percentage;
  static double getMargin(BuildContext context, {double percentage = 0.05}) => getSize(context).width * percentage;

  // Kích thước chữ
  static double getFontSize(BuildContext context, {double percentage = 0.03}) => getSize(context).height * percentage;

  // Vùng an toàn (Không bị che bởi các phần khác của hệ thống)
  static EdgeInsets getSafeAreaInsets(BuildContext context) => MediaQuery.of(context).padding;

  // Thiết kế respon
  static bool isSmallScreen(BuildContext context) => getScreenWidth(context) < 375;
  static bool isMediumScreen(BuildContext context) => getScreenWidth(context) >= 375 && getScreenWidth(context) < 600;
  static bool isLargeScreen(BuildContext context) => getScreenWidth(context) >= 600;
  // Lấy kích thước vùng không bị che bởi bàn phím
  static double getUsableHeight(BuildContext context) {
    return getScreenHeight(context) - MediaQuery.of(context).viewInsets.bottom;

  }  // Lấy kích thước vùng không bị che bởi hành động giảm chiều dài từ trên xuống ( giống kiểu chế độ thu gọn)
  static double getUsableHeight2(BuildContext context) {
    return getScreenHeight(context) - MediaQuery.of(context).viewInsets.top;
  }
}