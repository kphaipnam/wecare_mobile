import 'package:exe201/utils/app_layouts.dart';
import 'package:flutter/cupertino.dart';

import '../utils/app_styles.dart';

class ReelShop extends StatefulWidget {
  const ReelShop({super.key});

  @override
  State<ReelShop> createState() => _ReelShopState();
}

class _ReelShopState extends State<ReelShop> {
  @override
  Widget build(BuildContext context) {
    return Align( alignment: Alignment.center, child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/wecare_512.png',
          width: AppLayout.getSize(context).width * 0.4,
          alignment: Alignment.center,
        ),
        SizedBox(height: 16.0),
        // SizedBox(
        //   width: AppLayout.getSize(context).width * 0.9,
        //   child: Text(
        //     "Đón chờ tính năng mới xuất hiện trong tương lai nhé",
        //     style: Styles.heading2,
        //     maxLines: 3,
        //     softWrap: true,
        //     overflow: TextOverflow.fade,
        //   ),
        // ),
      ],
    ));
  }
}
