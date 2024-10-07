import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/app_styles.dart';

class MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const MenuItem(
      {Key? key, required this.icon, required this.label, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Styles.text2Color, width: 2),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: ListTile(
            leading: Icon(icon, color: Colors.green),
            title: Text(
              label,
              style: Styles.heading3.copyWith(fontWeight: FontWeight.normal),
            ),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.green),
            // onTap: onTap,
          ),
        ));
  }
}
