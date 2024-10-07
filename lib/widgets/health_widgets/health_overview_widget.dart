import 'package:exe201/widgets/health_widgets/healthy_idex%20_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HealthOverview extends StatelessWidget {
  const HealthOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Panel - Health Stats
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gout (custom category label)
                Row(
                  children: [
                    Text(
                      'Gout',
                      style: TextStyle(color: Colors.orange),
                    ),
                    Spacer(),
                    Icon(
                      Icons.local_hospital,
                      color: Colors.grey,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                // Health Stats (e.g., Blood sugar, Uric acid, etc.)
                HealthyIndex(statName: 'Blood sugar', statValue: '100'),
                HealthyIndex(statName: 'Uric acid', statValue: '100'),
                HealthyIndex(statName: 'Weight', statValue: '100'),
                HealthyIndex(statName: 'Blood pressure', statValue: '100'),
              ],
            ),
          ),

          SizedBox(width: 16),

          // Right Panel - Health input
          Expanded(
            child: Column(
              children: [
                Container(
                  width: 120,
                  height: 120,
                  child: Stack(
                    children: [
                      CircularProgressIndicator(
                        value: 0.75,
                        strokeWidth: 8,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                      ),
                      Center(
                        child: Text(
                          'Fine',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                IconButton(
                  onPressed: () {
                    // Health input action
                  },
                  icon: Icon(Icons.edit),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
