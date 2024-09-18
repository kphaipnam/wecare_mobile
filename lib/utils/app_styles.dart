import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
Color primary = const Color(0xFF526D82);


class Styles {
  static Color primaryColor = primary;
  static Color bgColor = const Color(0xFFF9F9F9);
  static Color textColor = const Color(0xFF526D82);
  static Color text2Color = const Color(0xffff4d01);
  static Color cardColor = const Color(0xFFFFFFFF);
  static Color buttonColor = const Color(0xFFffa600);
  static TextStyle heading = GoogleFonts.robotoSlab(
    textStyle:TextStyle(fontSize: 35, color: textColor, fontWeight: FontWeight.bold),);
  static TextStyle heading1 = GoogleFonts.robotoSlab(textStyle:TextStyle(
      fontSize: 22, color: textColor, fontWeight: FontWeight.bold),);
  static TextStyle heading2 = GoogleFonts.robotoSlab( textStyle:TextStyle(
      fontSize: 19, color: Colors.grey.shade600, fontWeight: FontWeight.w500));
  static TextStyle heading3 = GoogleFonts.robotoSlab(textStyle:TextStyle(
      fontSize: 15, color: Colors.grey.shade600, fontWeight: FontWeight.w500),);
  static TextStyle notification = GoogleFonts.robotoSlab(textStyle:TextStyle(
      fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),);
  static DecorationImage imageDefault = DecorationImage(
    image: AssetImage('assets/images/logo3_1'),
    fit: BoxFit.cover,
  );


}

