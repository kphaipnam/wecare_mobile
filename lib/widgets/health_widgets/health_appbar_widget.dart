import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class HealthAppBar extends StatelessWidget {
  final Size size;
  const HealthAppBar({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.orangeAccent),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              'Hồ sơ sức khỏe',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 18,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              // Navigate to Menu
            },
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
