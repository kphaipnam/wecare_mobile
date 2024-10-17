import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../controllers/health_metric_controller.dart';
import '../../models/health_metric_model.dart';
import '../../utils/app_layouts.dart';
import '../../utils/app_styles.dart';

void CustomFormDialog(BuildContext context) {


  // Fetch the HealthMetricController
  final healthController = Get.find<HealthMetricController>();

  // Check if healthMetricList is not null and has data
  final healthMetric = healthController.healthMetricList?.isNotEmpty ?? false
      ? healthController.healthMetricList![0]
      : HealthMetricModel(
          id: '',
          createdBy: '',
          createdDate: null,
          lastUpdatedBy: '',
          lastUpdatedDate: null,
          isDeleted: null,
          userId: '',
          dateRecorded: null,
          bloodSugar: 0,
          uricAcid: 0,
          weight: 0,
          bloodPressure: 'null',
          note: 'null'); // Default or empty model

  double selectedBloodSugar = healthMetric.bloodSugar ?? 0.0;
  double selectedUricAcid = healthMetric.uricAcid ?? 0.0;
  double selectedWeight = healthMetric.weight ?? 10.0;

  final size = AppLayout.getSize(context);


  final TextEditingController bloodPressureController =
      TextEditingController(text: healthMetric.bloodPressure ?? '');
  final TextEditingController noteController =
      TextEditingController(text: healthMetric.note ?? '');

  List<double> bloodSugarValues = List.generate(251, (index) => index / 10);
  List<double> uricAcidValues = List.generate(101, (index) => index / 10);
  List<double> weightValues = List.generate(300, (index) => 10.0 + index / 2);

  int initialBloodSugarIndex =
      bloodSugarValues.indexOf(selectedBloodSugar) != -1
          ? bloodSugarValues.indexOf(selectedBloodSugar)
          : 0;
  int initialUricAcidIndex = uricAcidValues.indexOf(selectedUricAcid) != -1
      ? uricAcidValues.indexOf(selectedUricAcid)
      : 0;
  int initialWeightIndex = weightValues.indexOf(selectedWeight) != -1
      ? weightValues.indexOf(selectedWeight)
      : 0;

  AwesomeDialog(
    context: context,
    dialogType: DialogType.info,
    animType: AnimType.bottomSlide,
    transitionAnimationDuration: Duration(milliseconds: 400),
    title: 'Enter Health Information',
    body: AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.slowMiddle,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Chỉnh sửa thông tin sức khỏe',
              style: Styles.heading3.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            Gap(size.height * 0.01),

            // Blood Sugar Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text('Đường huyết',
                        style: Styles.normal2.copyWith(
                            color: Colors.black, fontWeight: FontWeight.w700))),
                SizedBox(
                  width: 120,
                  height: 38,
                  child: CupertinoPicker(
                    looping: true,
                    itemExtent: 32.0,
                    scrollController: FixedExtentScrollController(
                        initialItem: initialBloodSugarIndex),
                    onSelectedItemChanged: (index) {
                      selectedBloodSugar = bloodSugarValues[index];
                    },
                    children: bloodSugarValues.map((value) {
                      return Align(
                        alignment: Alignment.center,
                        child: Text(
                          '${value.toStringAsFixed(1)} mmol/l',
                          style: Styles.normal2.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                              wordSpacing: 3,
                              letterSpacing: 1),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            Gap(size.height * 0.02),

            // Uric Acid Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text('Axit uric',
                        style: Styles.normal2.copyWith(
                            color: Colors.black, fontWeight: FontWeight.w700))),
                SizedBox(
                  width: 120,
                  height: 38,
                  child: CupertinoPicker(
                    looping: true,
                    itemExtent: 32.0,
                    scrollController: FixedExtentScrollController(
                        initialItem: initialUricAcidIndex),
                    onSelectedItemChanged: (index) {
                      selectedUricAcid = uricAcidValues[index];
                    },
                    children: uricAcidValues.map((value) {
                      return Center(
                        child: Text(
                          '${value.toStringAsFixed(1)} mmol/l',
                          style: Styles.normal2.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                              wordSpacing: 3,
                              letterSpacing: 1),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            Gap(size.height * 0.02),

            // Weight Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text('Cân nặng',
                        style: Styles.normal2.copyWith(
                            color: Colors.black, fontWeight: FontWeight.w700))),
                SizedBox(
                  width: 120,
                  height: 38,
                  child: CupertinoPicker(
                    looping: true,
                    itemExtent: 32.0,
                    scrollController: FixedExtentScrollController(
                        initialItem: initialWeightIndex),
                    onSelectedItemChanged: (index) {
                      selectedWeight = weightValues[index];
                    },
                    children: weightValues.map((value) {
                      return Center(
                        child: Text(
                          '${value.toStringAsFixed(1)} kg',
                          style: Styles.normal2.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                              wordSpacing: 3,
                              letterSpacing: 1),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            Gap(size.height * 0.02),

            // Blood Pressure Input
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
                    borderSide: BorderSide(color: Styles.text3Color, width: 3)),
              ),
            ),
            Gap(size.height * 0.02),

            // Notes Input
            TextFormField(
              keyboardType: TextInputType.multiline,
              controller: noteController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Ghi chú',
                labelStyle: Styles.normal2
                    .copyWith(color: Colors.black, fontWeight: FontWeight.w700),
                hintText: 'Bạn còn điều gì muốn nhắc nhở Wecare không?',
                hintStyle: Styles.normal2
                    .copyWith(color: Colors.black, fontWeight: FontWeight.w500),
                focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Styles.text3Color, width: 3)),
              ),
            ),
          ],
        ),
      ),
    ),
    btnOkText: 'Lưu',
    btnOkColor: Styles.text3Color,
    btnOkOnPress: () async {
      String bloodPressure = bloodPressureController.text;
      String note = noteController.text;

      final updatedMetric = HealthMetricModel(
        id: healthMetric.id,
        bloodSugar: selectedBloodSugar,
        uricAcid: selectedUricAcid,
        weight: selectedWeight,
        bloodPressure: bloodPressure,
        userId: healthMetric.userId,
        note: note,
        lastUpdatedBy: healthMetric.userId,
        createdBy: healthMetric.createdBy,
        createdDate: healthMetric.createdDate,
        lastUpdatedDate: DateTime.now(),
        isDeleted: healthMetric.isDeleted,
        dateRecorded: healthMetric.dateRecorded,
      );
      print(updatedMetric);
      await Get.find<HealthMetricController>()
          .createHealthMetric();
      await Get.find<HealthMetricController>()
          .updateHealthMetric(data: updatedMetric.toJson());
      await Get.find<HealthMetricController>().getHealthMetric();
    },
    btnCancelText: 'Hủy thay đổi',
    btnCancelColor: Styles.text2Color,
    btnCancelOnPress: () {},
  ).show();
}
