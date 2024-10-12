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
  });

  factory HealthMetricModel.fromJson(Map<String, dynamic> json) {
    return HealthMetricModel(
      id: json['id'],
      createdBy: json['createdBy'],
      createdDate: DateTime.parse(json['createdDate']),
      lastUpdatedBy: json['lastUpdatedBy'],
      lastUpdatedDate: DateTime.parse(json['lastUpdatedDate']),
      isDeleted: json['isDeleted'],
      userId: json['userId'],
      dateRecorded: DateTime.parse(json['dateRecorded']),
      bloodSugar: (json['bloodSugar'] as num).toDouble(),
      uricAcid: (json['uricAcid'] as num).toDouble(),
      weight: (json['weight'] as num).toDouble(),
      bloodPressure: json['bloodPressure'],
      note: json['note'],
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
    };
  }
}
