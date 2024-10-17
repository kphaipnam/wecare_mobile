import 'package:exe201/models/user_model.dart';

class HealthMetricModel {
  String? id;
  String? createdBy;
  DateTime? createdDate;
  String? lastUpdatedBy;
  DateTime? lastUpdatedDate;
  bool? isDeleted;
  String userId;
  DateTime? dateRecorded;
  double bloodSugar;
  double uricAcid;
  double weight;
  String bloodPressure;
  String note;
  UserModel? user; // Thêm trường user

  HealthMetricModel({
    required this.id,
    required this.createdBy,
    required this.createdDate,
    required this.lastUpdatedBy,
    required this.lastUpdatedDate,
    required this.isDeleted,
    required this.userId,
    required this.dateRecorded,
    required this.bloodSugar,
    required this.uricAcid,
    required this.weight,
    required this.bloodPressure,
    required this.note,
    this.user,
  });

  factory HealthMetricModel.fromJson(Map<String, dynamic> json) {
    return HealthMetricModel(
      id: json['id'] ?? '',
      createdBy: json['createdBy'] ?? '',
      createdDate: _parseDate(json['createdDate']),
      lastUpdatedBy: json['lastUpdatedBy'] ?? '',
      lastUpdatedDate: _parseDate(json['lastUpdatedDate']),
      isDeleted: json['isDeleted'] ?? false,
      userId: json['userId'] ?? '',
      dateRecorded: _parseDate(json['dateRecorded']),
      bloodSugar: (json['bloodSugar'] as num?)?.toDouble() ?? 0.0,
      uricAcid: (json['uricAcid'] as num?)?.toDouble() ?? 0.0,
      weight: (json['weight'] as num?)?.toDouble() ?? 0.0,
      bloodPressure: json['bloodPressure'] ?? '',
      note: json['note'] ?? '',
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isDeleted': isDeleted,
      'userId': userId,
      'bloodSugar': bloodSugar,
      'uricAcid': uricAcid,
      'weight': weight,
      'bloodPressure': bloodPressure,
      'note': note,
      'user': user?.toJsonUpdate(),
    };
  }

  static DateTime? _parseDate(String? dateString) {
    if (dateString == null || dateString == '0001-01-01T00:00:00') {
      return null;
    }
    return DateTime.tryParse(dateString);
  }
}
