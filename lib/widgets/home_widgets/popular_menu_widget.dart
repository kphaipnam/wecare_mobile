import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../utils/app_styles.dart';
import '../others/custom_snackbar.dart';

class PopularMenuItem extends StatelessWidget {
  final Size size;

  const PopularMenuItem({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            showCustomTopSnackbar(title: 'dd', content: 'ddd');
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Styles.cardColor,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/images/card_0.png',
                                  height: size.height * 0.1,
                                ),
                                Text(
                                  'Gout',
                                  style: Styles.normal.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.black),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Gap(10),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            showCustomTopSnackbar(title: 'dd', content: 'ddd');
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Styles.cardColor,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/images/card_1.png',
                                  height: size.height * 0.1,
                                ),
                                Text(
                                  'Tiểu đường',
                                  style: Styles.normal.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.black),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  Gap(10),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        showCustomTopSnackbar(
                            title: 'Đã hết rồi',
                            content:
                            'Chúng tôi vẫn đang làm việc để có thể hỗ trợ nhiều loại bệnh hơn!');
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: Styles.cardColor,
                            borderRadius: BorderRadius.circular(15)),
                        padding: EdgeInsets.all(10),
                        child: Expanded(
                          child: Image.asset(
                            'assets/images/card_3.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Gap(10),
            Expanded(
              child: InkWell(
                onTap: () {
                  showCustomTopSnackbar(title: 'dd', content: 'ddd');
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: Styles.cardColor,
                      borderRadius: BorderRadius.circular(15)),
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/card_2.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Gap(10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            'Thực đơn \nthịnh hành',
                            style: Styles.normal.copyWith(
                                fontWeight: FontWeight.w900, color: Colors.black),
                            textAlign: TextAlign.start,
                          ),
                          Spacer(),
                          Flexible(
                            child: Image(
                              image: AssetImage('assets/images/increase_arrow.png'),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ));
  }
}
