import 'package:exe201/controllers/user_controller.dart';
import 'package:exe201/providers/survey_provider.dart';
import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';
import '../utils/app_styles.dart';
import '../widgets/others/custom_snackbar.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  final _formKey = GlobalKey<FormState>();
  List<String> _tempSelectedDisease = [];

  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    final surveyProvider = Provider.of<SurveyProvider>(context, listen: false);
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Quay lại',
            onPressed: () {
              if (surveyProvider.currentStep > 1) {
                Provider.of<SurveyProvider>(context, listen: false)
                    .updateStep(surveyProvider.currentStep - 1);
              } else {
                Get.offAllNamed('/navigation');
              }
            },
            icon: Icon(Icons.arrow_back_ios_new),
          ),
          toolbarHeight: size.height * 0.1,
          title: Column(children: [
            Consumer<SurveyProvider>(builder: (context, surveyProvider, child) {
              return TweenAnimationBuilder<double>(
                tween: Tween<double>(
                    begin: 0,
                    end: surveyProvider.completedFields /
                        surveyProvider.totalFields),
                duration: Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return LinearProgressIndicator(
                    // backgroundColor: Styles.text2Color,
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Styles.text3Color),
                    value: value,
                  );
                },
              );
            }),
          ]),
        ),
        body:
            Consumer<SurveyProvider>(builder: (context, surveyProvider, child) {
          return Padding(
            padding: EdgeInsets.all(0),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
              child: surveyProvider.currentStep == 1
                  ? _firstSurvey(context, _tempSelectedDisease, (disease) {
                      setState(() {
                        if (_tempSelectedDisease.contains(disease)) {
                          _tempSelectedDisease.remove(disease);
                        } else {
                          _tempSelectedDisease.add(disease);
                        }
                      });
                    })
                  : _secondSurvey(context, surveyProvider),
            ),
          );
        }));
  }
}

/// first Survey for disease and .....

Widget _firstSurvey(BuildContext context, List<String> _tempSelectedDisease,
    Function(String) onDiseaseToggle) {
  final size = AppLayout.getSize(context);
  return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Text(
              'Tình trạng sức khỏe hiện tại \n của bạn',
              style: Styles.heading2.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            Image.asset('assets/images/wecare_512.png',
                width: size.width * 0.2),
            Spacer(),
            Tooltip(
              textAlign: TextAlign.center,
              margin: EdgeInsets.all(10),
              message:
                  'Gout là.....Gout là.....Gout là.....Gout là.....Gout là.....Gout là.....Gout là.....Gout là.....Gout là.....',
              child: ElevatedButton(
                  onPressed: () => onDiseaseToggle('Gout'),
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(size.width * 0.9, size.height * 0.2),
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.1,
                        vertical: size.height * 0.05),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: Styles.text2Color, width: 2),
                    ),
                    backgroundColor: !_tempSelectedDisease.contains("Gout")
                        ? Colors.white
                        : Styles.text2Color,
                  ),
                  child: Text(
                    'Gout',
                    style: !_tempSelectedDisease.contains("Gout")
                        ? Styles.heading2.copyWith(color: Colors.black)
                        : Styles.heading2.copyWith(color: Colors.white),
                  )),
            ),
            Spacer(),
            Tooltip(
              textAlign: TextAlign.center,
              margin: EdgeInsets.all(10),
              message:
                  'Tiểu đường là....Tiểu đường là....Tiểu đường là....Tiểu đường là....Tiểu đường là....Tiểu đường là....Tiểu đường là....',
              child: ElevatedButton(
                  onPressed: () => onDiseaseToggle('Tiểu đường'),
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(size.width * 0.9, size.height * 0.2),
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.1,
                        vertical: size.height * 0.05),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: Styles.text2Color, width: 2),
                    ),
                    backgroundColor:
                        !_tempSelectedDisease.contains("Tiểu đường")
                            ? Colors.white
                            : Styles.text2Color,
                  ),
                  child: Text('Tiểu đường',
                      style: !_tempSelectedDisease.contains("Tiểu đường")
                          ? Styles.heading2.copyWith(color: Colors.black)
                          : Styles.heading2.copyWith(color: Colors.white))),
            ),
            Spacer(),
            Tooltip(
              textAlign: TextAlign.center,
              margin: EdgeInsets.all(10),
              message: 'Tiếp tục sang trang tiếp theo',
              child: ElevatedButton(
                  onPressed: () {
                    _tempSelectedDisease.isEmpty
                        ? null
                        : context
                            .read<SurveyProvider>()
                            .updateSelectedDisease(_tempSelectedDisease);
                  },
                  autofocus: true,
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(size.width * 0.9, size.height * 0.05),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(
                          color: _tempSelectedDisease.isEmpty
                              ? Colors.grey
                              : Styles.text2Color,
                          width: 2),
                    ),
                    backgroundColor: _tempSelectedDisease.isEmpty
                        ? Colors.grey
                        : Styles.text2Color,
                  ),
                  child: Text(
                    'Tiếp tục',
                    style: Styles.heading4.copyWith(color: Colors.white),
                  )),
            ),
            Spacer(),
          ],
        ),
      ]);
}

/// Second Survey for weight and .....
Widget _secondSurvey(BuildContext context, SurveyProvider surveyProvider) {
  final size = AppLayout.getSize(context);

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset('assets/images/wecare_512.png', width: size.width * 0.2),
        Spacer(),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(children: [
            TextSpan(
              text: 'Cân nặng',
              style: Styles.heading1.copyWith(color: Styles.text3Color),
            ),
            TextSpan(
              text: '\n của bạn',
              style: Styles.heading1,
            ),
          ]),
        ),
        Spacer(),
        Consumer<SurveyProvider>(builder: (context, surveyProvider, child) {
          return TextField(
            controller: surveyProvider.weightController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center, // Enable number input
            autofocus: true,
            onChanged: (value) {
              double? weight = double.tryParse(value);
              if (weight != null) {
                surveyProvider.updateTempWeight(weight);
              } else {
                showCustomTopSnackbar(
                    title: 'Lỗi rồi.',
                    content:
                        'Bạn kiểm tra lại cân nặng vừa nhập giúp wecare nha!');
              }
            },
            decoration: InputDecoration(
              suffixText: "Kg",

              // labelText: 'Nhập cân nặng vào đây',
              // labelStyle: Styles.heading4.copyWith(
              //   color: Colors.grey,
              // ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: Styles.text2Color,
                  width: 5.0,
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: Styles.text3Color,
                  width: 5.0,
                ),
              ),
            ),
          );
        }),
        Spacer(),
        GetBuilder<UserController>(builder: (controller) {
          return IconButton(
            onPressed: () {
              if (surveyProvider.selectedDisease.isNotEmpty ||
                  surveyProvider.tempWeight is double) {
                int selectedValue;

                // Check the contents of selectedDisease to determine selectedValue
                if (surveyProvider.selectedDisease.contains("Gout") &&
                    surveyProvider.selectedDisease.contains("Tiểu đường")) {
                  selectedValue = 2; // Both diseases selected
                } else if (surveyProvider.selectedDisease.contains("Gout")) {
                  selectedValue = 1; // Only Gout selected
                } else if (surveyProvider.selectedDisease.contains("Tiểu đường")) {
                  selectedValue = 0; // Only Tiểu đường selected
                } else {
                  selectedValue = -1; // No disease selected
                }

                // Now you can use selectedValue for your logic, like submitting the survey
                print("Selected Value: $selectedValue");

                // Example submission logic (you can modify it as needed)
                if (selectedValue >= 0) {
                  surveyProvider.submitSurvey();
                  controller.updateDiseaseType(data: UserModel(diseaseType: selectedValue));
                }

              } else {
                showCustomTopSnackbar(
                    title: 'Lỗi rồi',
                    content: 'Bạn kiểm tra lại các thông tin vừa nhập nha!');
              }
            },
            autofocus: true,
            icon: SvgPicture.asset('assets/icons/Group 36248.svg'),
            iconSize: size.height * 0.06,
            padding: EdgeInsets.all(size.height * 0.02),
            color: Styles.text2Color,
            tooltip: 'Hoàn tất',
          );
        }),
        Spacer(),
        SvgPicture.asset('assets/icons/Group 36253.svg'),
        Spacer(),
      ],
    ),
  );
}
