import 'package:flutter/cupertino.dart';

class HealthyIndex extends StatelessWidget {
  final String statName;
  final String statValue;
  const HealthyIndex({required this.statName, required this.statValue});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(statName, style: TextStyle(fontSize: 16)),
            Text(statValue, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
