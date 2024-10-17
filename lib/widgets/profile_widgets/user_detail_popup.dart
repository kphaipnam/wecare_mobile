import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:intl/intl.dart';

import '../../models/user_model.dart';
class UserDetailsPopup {
  static void show(BuildContext context, UserModel? user) {
    SmartDialog.show(
      alignment: Alignment.center,
      maskColor: Colors.black.withOpacity(0.5),
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          width: MediaQuery.of(context).size.width * 0.8,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "User Information",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildInfoRow("Full Name", user?.fullName  ?? 'Default Name'),
              _buildInfoRow("Email", user?.email ?? 'Default Email'),
              _buildInfoRow("Date of Birth", user == null ? 'Default Email' :DateFormat.yMMMd().format(user.dob ?? DateTime.now() )),
              _buildInfoRow("Address", user?.address ?? 'Default Address'),
              _buildInfoRow("Gender", user?.gender as String),
              _buildInfoRow("Phone", user!.phone ?? 'null' ),
              _buildInfoRow("Disease Type", user.diseaseType as String),
              _buildInfoRow("User Type", user.userType as String),
              _buildInfoRow("User Role", user.userRole as String),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  SmartDialog.dismiss();
                },
                child: Text("Close"),
              ),
            ],
          ),
        );
      },
    );
  }

  static Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
