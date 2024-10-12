import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../providers/health_provider.dart';
import '../../utils/app_styles.dart';

void CustomFormDialog(BuildContext context) {
  double selectedBloodSugar = 0.0;
  double selectedUricAcid = 0.0;
  double selectedWeight = 10.0;

  final size = AppLayout.getSize(context);
  final TextEditingController bloodPressureController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  List<double> bloodSugarValues = List.generate(251, (index) => index / 10);
  List<double> uricAcidValues = List.generate(101, (index) => index / 10);
  List<double> weightValues = List.generate(171, (index) => 10.0 + index / 2);

  AwesomeDialog(
    context: context,
    dialogType: DialogType.info,
    animType: AnimType.bottomSlide,
    transitionAnimationDuration: Duration(milliseconds: 400),
    title: 'Enter Health Information',
    body:AnimatedContainer(
  duration: Duration(milliseconds: 300),
  curve: Curves.slowMiddle,
  child:  Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Chỉnh sửa thông tin sức khỏe',
            style: Styles.heading3.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          Gap(size.height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text('Đường huyết',
                      style: Styles.normal2.copyWith(
                          color: Colors.black, fontWeight: FontWeight.w700))),
              SizedBox(
                width: 110,
                height: 50,
                child: CupertinoPicker(

                  // backgroundColor: Styles.text3Color,
                  looping: true,
                  itemExtent: 32.0,
                  onSelectedItemChanged: (index) {
                    selectedBloodSugar = bloodSugarValues[index];
                  },
                  children: bloodSugarValues.map((value) {
                    return Align(
                        alignment: Alignment.center,
                        child: Text('${value.toStringAsFixed(1)} mmol/l',
                            style: Styles.normal2.copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                                wordSpacing: 3,
                                letterSpacing: 1)));
                  }).toList(),
                ),
              ),
              // Flexible(child: Text('mmol/L')),
            ],
          ),
          Gap(size.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text('Axit uric',
                      style: Styles.normal2.copyWith(
                          color: Colors.black, fontWeight: FontWeight.w700))),
              SizedBox(
                width: 110,
                height: 50,
                child: CupertinoPicker(
                  looping: true,
                  itemExtent: 32.0,
                  onSelectedItemChanged: (index) {
                    selectedUricAcid = uricAcidValues[index];
                  },
                  children: uricAcidValues.map((value) {
                    return Center(
                        child: Text('${value.toStringAsFixed(1)} mmol/l',
                            style: Styles.normal2.copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                                wordSpacing: 3,
                                letterSpacing: 1)));
                  }).toList(),
                ),
              ),
            ],
          ),
          Gap(size.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text('Cân nặng',
                      style: Styles.normal2.copyWith(
                          color: Colors.black, fontWeight: FontWeight.w700))),
              SizedBox(
                width: 110,
                height: 50,
                child: CupertinoPicker(
                  looping: true,
                  itemExtent: 32.0,
                  onSelectedItemChanged: (index) {
                    selectedWeight = weightValues[index];
                  },
                  children: weightValues.map((value) {
                    return Center(
                        child: Text('${value.toStringAsFixed(1)} kg',
                            style: Styles.normal2.copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                                wordSpacing: 3,
                                letterSpacing: 1)));
                  }).toList(),
                ),
              ),
            ],
          ),
          Gap(size.height * 0.02),
          TextFormField(
            controller: bloodPressureController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: 'Huyết áp (e.g. 120/80)',
              labelStyle: Styles.normal2
                  .copyWith(color: Colors.black, fontWeight: FontWeight.w700),
              hintText: 'Ví dụ: 120/80',
              hintStyle: Styles.normal2
                  .copyWith(color: Colors.black, fontWeight: FontWeight.w500),
              focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: Styles.text3Color, width: 3)),
              errorBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: Colors.red, width: 3)),
            ),
            validator: (value) {
              Provider.of<HealthProvider>(context, listen: false)
                  .validateBloodPressure(value!);
            },
            onChanged: (value) {},
          ),
          TextFormField(
            keyboardType: TextInputType.multiline,
            controller: noteController,
            maxLines: 3,
            expands: false,
            decoration: InputDecoration(

              labelText: 'Ghi chú',
              labelStyle: Styles.normal2
                  .copyWith(color: Colors.black, fontWeight: FontWeight.w700),

              hintText: 'Bạn còn điều gì muốn nhắc nhở Wecare không?',
              hintStyle: Styles.normal2
                  .copyWith(color: Colors.black, fontWeight: FontWeight.w500),
              focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: Styles.text3Color, width: 3)),
              errorBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: Colors.red, width: 3)),
            ),
          ),
        ],
      ),
    ),),
    btnOkText: 'Lưu',
    btnOkColor: Styles.text3Color,
    btnOkOnPress: () {
      String bloodPressure = bloodPressureController.text;
      String note = noteController.text;

      print({
        "bloodSugar": selectedBloodSugar,
        "uricAcid": selectedUricAcid,
        "weight": selectedWeight,
        "bloodPressure": bloodPressure,
        "note": note,
      });
    },
    btnCancelText: 'Hủy thay đổi',
    btnCancelColor: Styles.text2Color,
    btnCancelOnPress: () {},
  ).show();
}
