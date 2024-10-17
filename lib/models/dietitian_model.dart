import 'package:exe201/models/menu_pagination.dart';

class DietitianModel {
  String? name;
  String? email;
  String? phone;
  String? specialization;
  String? imageUrl;
  List<MenuPagination>? menus;
  String? id;
  String? createdBy;
  DateTime? createdDate;
  String? lastUpdatedBy;
  DateTime? lastUpdatedDate;
  bool? isDeleted;

  DietitianModel({
    this.name,
    this.email,
    this.phone,
    this.specialization,
    this.imageUrl,
    this.menus,
    this.id,
    this.createdBy,
    this.createdDate,
    this.lastUpdatedBy,
    this.lastUpdatedDate,
    this.isDeleted,
  });

  factory DietitianModel.fromJson(Map<String, dynamic> json) {
    return DietitianModel(
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      specialization: json['specialization'],
      imageUrl: json['imageUrl'],
      menus: (json['menus'] != null)
          ? (json['menus'] as List).map((e) => e != null ? MenuPagination.fromJson(e) : null).where((e) => e != null).cast<MenuPagination>().toList()
          : [],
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
      'name': name,
      'email': email,
      'phone': phone,
      'specialization': specialization,
      'imageUrl': imageUrl,
      'menus': menus?.map((e) => e.toJson()).toList() ?? [],
      'id': id,
      'createdBy': createdBy,
      'createdDate': createdDate?.toIso8601String(),
      'lastUpdatedBy': lastUpdatedBy,
      'lastUpdatedDate': lastUpdatedDate?.toIso8601String(),
      'isDeleted': isDeleted,
    };
  }
}
