class DietitianModel {
  String name;
  String email;
  String phone;
  String specialization;
  String? imageUrl;
  List<Menu> menus;
  String id;
  String createdBy;
  DateTime createdDate;
  String lastUpdatedBy;
  DateTime lastUpdatedDate;
  bool isDeleted;

  DietitianModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.specialization,
    this.imageUrl,
    required this.menus,
    required this.id,
    required this.createdBy,
    required this.createdDate,
    required this.lastUpdatedBy,
    required this.lastUpdatedDate,
    required this.isDeleted,
  });

  factory DietitianModel.fromJson(Map<String, dynamic> json) {
    return DietitianModel(
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      specialization: json['specialization'],
      imageUrl: json['imageUrl'],
      menus: (json['menus'] as List).map((e) => Menu.fromJson(e)).toList(),
      id: json['id'],
      createdBy: json['createdBy'],
      createdDate: DateTime.parse(json['createdDate']),
      lastUpdatedBy: json['lastUpdatedBy'],
      lastUpdatedDate: DateTime.parse(json['lastUpdatedDate']),
      isDeleted: json['isDeleted'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'specialization': specialization,
      'imageUrl': imageUrl,
      'menus': menus.map((e) => e.toJson()).toList(),
      'id': id,
      'createdBy': createdBy,
      'createdDate': createdDate.toIso8601String(),
      'lastUpdatedBy': lastUpdatedBy,
      'lastUpdatedDate': lastUpdatedDate.toIso8601String(),
      'isDeleted': isDeleted,
    };
  }
}

class Menu {
  String dietitianId;
  String menuName;
  String description;
  int suitableFor;
  String? imageUrl;
  int status;
  bool isActive;
  int totalCalories;
  int totalCarbohydrates;
  int totalProtein;
  int totalFat;
  int totalFiber;
  int totalSugar;
  int totalPurine;
  int totalCholesterol;
  String id;
  String? createdBy;
  DateTime? createdDate;
  String? lastUpdatedBy;
  DateTime? lastUpdatedDate;
  bool isDeleted;

  Menu({
    required this.dietitianId,
    required this.menuName,
    required this.description,
    required this.suitableFor,
    this.imageUrl,
    required this.status,
    required this.isActive,
    required this.totalCalories,
    required this.totalCarbohydrates,
    required this.totalProtein,
    required this.totalFat,
    required this.totalFiber,
    required this.totalSugar,
    required this.totalPurine,
    required this.totalCholesterol,
    required this.id,
    this.createdBy,
    this.createdDate,
    this.lastUpdatedBy,
    this.lastUpdatedDate,
    required this.isDeleted,
  });

  factory Menu.fromJson(Map<String, dynamic> json) {
    return Menu(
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
      'id': id,
      'createdBy': createdBy,
      'createdDate': createdDate?.toIso8601String(),
      'lastUpdatedBy': lastUpdatedBy,
      'lastUpdatedDate': lastUpdatedDate?.toIso8601String(),
      'isDeleted': isDeleted,
    };
  }
}
