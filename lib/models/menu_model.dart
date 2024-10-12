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
      dietitianId: json['dietitianId'],
      menuName: json['menuName'],
      description: json['description'],
      suitableFor: json['suitableFor'],
      imageUrl: json['imageUrl'],
      status: json['status'],
      isActive: json['isActive'],
      totalCalories: json['totalCalories'],
      totalCarbohydrates: json['totalCarbohydrates'],
      totalProtein: json['totalProtein'],
      totalFat: json['totalFat'],
      totalFiber: json['totalFiber'],
      totalSugar: json['totalSugar'],
      totalPurine: json['totalPurine'],
      totalCholesterol: json['totalCholesterol'],
      dietitian: json['dietitian'] != null ? DietitianModel.fromJson(json['dietitian']) : null,
      menuDishes: json['menuDishes'] ?? [],
      menuDietPlans: json['menuDietPlans'] ?? [],
      id: json['id'],
      createdBy: json['createdBy'],
      createdDate: json['createdDate'] != null ? DateTime.parse(json['createdDate']) : null,
      lastUpdatedBy: json['lastUpdatedBy'],
      lastUpdatedDate: json['lastUpdatedDate'] != null ? DateTime.parse(json['lastUpdatedDate']) : null,
      isDeleted: json['isDeleted'],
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
}
