import 'package:exe201/models/dietitian_model.dart';

import 'dietitian_model.dart';  // Importing the Dietitian model

class MenuModel {
  String? dietitianId;
  String? menuName;
  String? description;
  int? suitableFor;
  String? imageUrl;
  int? status;
  bool? isActive;
  int? totalCalories;
  int? totalCarbohydrates;
  int? totalProtein;
  int? totalFat;
  int? totalFiber;
  int? totalSugar;
  int? totalPurine;
  int? totalCholesterol;
  DietitianModel? dietitian;
  List<dynamic>? menuDishes;
  List<dynamic>? menuDietPlans;
  String? id;
  String? createdBy;
  DateTime? createdDate;
  String? lastUpdatedBy;
  DateTime? lastUpdatedDate;
  bool? isDeleted;

  MenuModel({
    this.dietitianId,
    this.menuName,
    this.description,
    this.suitableFor,
    this.imageUrl,
    this.status,
    this.isActive,
    this.totalCalories,
    this.totalCarbohydrates,
    this.totalProtein,
    this.totalFat,
    this.totalFiber,
    this.totalSugar,
    this.totalPurine,
    this.totalCholesterol,
    this.dietitian,
    this.menuDishes,
    this.menuDietPlans,
    this.id,
    this.createdBy,
    this.createdDate,
    this.lastUpdatedBy,
    this.lastUpdatedDate,
    this.isDeleted,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      dietitianId: json['dietitianId'] as String?,
      menuName: json['menuName'] as String?,
      description: json['description'] as String?,
      suitableFor: json['suitableFor'] as int?,
      imageUrl: json['imageUrl'] as String?,
      status: json['status'] as int?,
      isActive: json['isActive'] as bool?,
      totalCalories: json['totalCalories'] as int?,
      totalCarbohydrates: json['totalCarbohydrates'] as int?,
      totalProtein: json['totalProtein'] as int?,
      totalFat: json['totalFat'] as int?,
      totalFiber: json['totalFiber'] as int?,
      totalSugar: json['totalSugar'] as int?,
      totalPurine: json['totalPurine'] as int?,
      totalCholesterol: json['totalCholesterol'] as int?,
      dietitian: json['dietitian'] != null ? DietitianModel.fromJson(json['dietitian'] as Map<String, dynamic>) : null,
      menuDishes: (json['menuDishes'] as List<dynamic>? ?? []).where((e) => e != null).toList(),
      menuDietPlans: (json['menuDietPlans'] as List<dynamic>? ?? []).where((e) => e != null).toList(),
      id: json['id'] as String?,
      createdBy: json['createdBy'] as String?,
      createdDate: json['createdDate'] != null ? DateTime.parse(json['createdDate'] as String) : null,
      lastUpdatedBy: json['lastUpdatedBy'] as String?,
      lastUpdatedDate: json['lastUpdatedDate'] != null ? DateTime.parse(json['lastUpdatedDate'] as String) : null,
      isDeleted: json['isDeleted'] as bool?,
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'dietitianId': dietitianId,
      'menuName': menuName,
      'description': description,
      'suitableFor': suitableFor,
      'imageUrl': imageUrl,
      'status': status,
      'isActive': isActive,
      'totalCalories': totalCalories,
      'totalCarbohydrates': totalCarbohydrates,
      'totalProtein': totalProtein,
      'totalFat': totalFat,
      'totalFiber': totalFiber,
      'totalSugar': totalSugar,
      'totalPurine': totalPurine,
      'totalCholesterol': totalCholesterol,
      'dietitian': dietitian?.toJson(),  // Convert Dietitian object to JSON
      'menuDishes': menuDishes,
      'menuDietPlans': menuDietPlans,
      'id': id,
      'createdBy': createdBy,
      'createdDate': createdDate?.toIso8601String() ?? '0',
      'lastUpdatedBy': lastUpdatedBy,
      'lastUpdatedDate': lastUpdatedDate?.toIso8601String() ?? '0',
      'isDeleted': isDeleted,
    };
  }
  @override
  String toString() {
    return 'MenuModel(dietitianId: $dietitianId, menuName: $menuName, description: $description, suitableFor: $suitableFor, '
        'imageUrl: $imageUrl, status: $status, isActive: $isActive, totalCalories: $totalCalories, totalCarbohydrates: $totalCarbohydrates, '
        'totalProtein: $totalProtein, totalFat: $totalFat, totalFiber: $totalFiber, totalSugar: $totalSugar, totalPurine: $totalPurine, '
        'totalCholesterol: $totalCholesterol, dietitian: ${dietitian?.toString()}, menuDishes: $menuDishes, menuDietPlans: $menuDietPlans, '
        'id: $id, createdBy: $createdBy, createdDate: $createdDate, lastUpdatedBy: $lastUpdatedBy, lastUpdatedDate: $lastUpdatedDate, '
        'isDeleted: $isDeleted) | \n';
  }
}
