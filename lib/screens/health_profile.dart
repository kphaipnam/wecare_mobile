import 'package:exe201/utils/app_layouts.dart';
import 'package:exe201/widgets/health_widgets/health_appbar_widget.dart';
import 'package:exe201/widgets/health_widgets/health_overview_widget.dart';
import 'package:exe201/widgets/health_widgets/healthy_idex%20_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HealthProfile extends StatefulWidget {
  const HealthProfile({super.key});

  @override
  State<HealthProfile> createState() => _HealthProfileState();
}

class _HealthProfileState extends State<HealthProfile> {
  @override
  Widget build(BuildContext context) {
    final size = AppLayout.getSize(context);
    return Scaffold(
      appBar: AppBar(
        title: HealthAppBar(size: size,),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tổng quan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            HealthOverview(),
            // Overview section (Left and Right Panels)
            SizedBox(height: 16),

            // Personalized Menu section
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                // Personalized menu action
              },
              child: Text('Personalized menu'),
            ),
            Text(
              'Update 3 days ago\n3 menu available',
              style: TextStyle(color: Colors.grey),
            ),

            // Bản báo cáo sức khỏe (Health Report)
            SizedBox(height: 16),
            Text(
              'Báo cáo sức khỏe',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),

            // Health report (Graph section)
            healthReportGraph(),
          ],
        ),
      ),
    );
  }

  // Widget for health stat row
  // Widget for health report graph section
  Widget healthReportGraph() {
    return Container(
      height: 200,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bạn có vẻ ổn', style: TextStyle(color: Colors.grey)),
          Expanded(
            child: Center(
              // Replace this with your actual graph rendering code
              child: Image.network(
                'https://via.placeholder.com/150', // Placeholder image for the graph
                fit: BoxFit.cover,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('05/05/2024'),
              Icon(Icons.arrow_forward),
              Text('05/06/2024'),
            ],
          ),
        ],
      ),
    );
  }
}
