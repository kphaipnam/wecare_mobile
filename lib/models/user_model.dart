import 'package:exe201/models/diet_plan_model.dart';

class UserModel {
  String? username;
  String? password;
  String? fullName;
  String? imageUrl;
  String? email;
  DateTime? dob;
  String? address;
  int? gender;
  String? phone;
  int? diseaseType;
  int? userType;
  int? userRole;
  String? id;
  String? createdBy;
  DateTime? createdDate;
  String? lastUpdatedBy;
  DateTime? lastUpdatedDate;
  List<DietPlanModel>? dietPlans;
  UserModel({
    this.username,
    this.password,
    this.fullName,
    this.phone,
    this.email,
    this.imageUrl,
    this.dob,
    this.address,
    this.gender,
    this.diseaseType,
    this.userType,
    this.userRole,
    this.id,
    this.createdBy,
    this.createdDate,
    this.lastUpdatedBy,
    this.lastUpdatedDate,
    this.dietPlans,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      fullName: json['fullName'] ?? '',
      imageUrl: json['imageUrl'],
      email: json['email'] ?? '',
      dob: json['dob'] != null ? DateTime.parse(json['dob']) : null,
      address: json['address'],
      gender: json['gender'],
      phone: json['phone'] ?? '',
      diseaseType: json['diseaseType'],
      userType: json['userType'],
      userRole: json['userRole'],
      id: json['id'] ?? '',
      createdBy: json['createdBy'],
      createdDate: json['createdDate'] != null
          ? DateTime.parse(json['createdDate'])
          : null,
      lastUpdatedBy: json['lastUpdatedBy'],
      lastUpdatedDate: json['lastUpdatedDate'] != null
          ? DateTime.parse(json['lastUpdatedDate'])
          : null,
      dietPlans: json['dietPlans'] != null
          ? (json['dietPlans'] as List)
              .map((item) => DietPlanModel.fromJson(item))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJsonAdd() {
    return {
      'username': username,
      'password': password,
      'fullName': fullName,
      'email': email,
      'phone': phone,
    };
  }

  Map<String, dynamic> toJsonUpdate() {
    return {
      'fullName': fullName,
      'email': email,
      'dob': dob?.toIso8601String(),
      'address': address,
      'gender': gender,
      'phone': phone,
      'diseaseType': diseaseType,
      'id': id,
    };
  }

  Map<String, dynamic> toJsonUpdateDisease() {
    return {
      'diseaseType': diseaseType,
    };
  }

  @override
  String toString() {
    return 'UserModel('
        'username: $username, '
        'fullName: $fullName, '
        'email: $email, '
        'phone: $phone, '
        'dob: ${dob?.toIso8601String()}, '
        'address: $address, '
        'gender: $gender, '
        'diseaseType: $diseaseType, '
        'id: $id, '
        'createdBy: $createdBy, '
        'createdDate: ${createdDate?.toIso8601String()}, '
        'lastUpdatedBy: $lastUpdatedBy, '
        'lastUpdatedDate: ${lastUpdatedDate?.toIso8601String()}'
        'DietPlan: $dietPlans,'
        ')';
  }
}
