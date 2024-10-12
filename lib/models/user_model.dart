class UserModel {
  String? username;
  String? password;
  String fullName;
  String imageUrl;
  String email;
  DateTime dob;
  String address;
  int gender;
  String phone;
  int diseaseType;
  int userType;
  int userRole;
  String id;
  String createdBy;
  DateTime createdDate;
  String lastUpdatedBy;
  DateTime lastUpdatedDate;

  UserModel({
    required this.username,
    required this.password,
    required this.fullName,
    required this.imageUrl,
    required this.email,
    required this.dob,
    required this.address,
    required this.gender,
    required this.phone,
    required this.diseaseType,
    required this.userType,
    required this.userRole,
    required this.id,
    required this.createdBy,
    required this.createdDate,
    required this.lastUpdatedBy,
    required this.lastUpdatedDate,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['username'],
      password: json['password'],
      fullName: json['fullName'],
      imageUrl: json['imageUrl'],
      email: json['email'],
      dob: DateTime.parse(json['dob']),
      address: json['address'],
      gender: json['gender'],
      phone: json['phone'],
      diseaseType: json['diseaseType'],
      userType: json['userType'],
      userRole: json['userRole'],
      id: json['id'],
      createdBy: json['createdBy'],
      createdDate: DateTime.parse(json['createdDate']),
      lastUpdatedBy: json['lastUpdatedBy'],
      lastUpdatedDate: DateTime.parse(json['lastUpdatedDate']),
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
  }  Map<String, dynamic> toJsonUpdate() {
    return {
      'fullName': fullName,
      'email': email,
      'dob': dob.toIso8601String(),
      'address': address,
      'gender': gender,
      'phone': phone,
      'diseaseType': diseaseType,
      'id': id,
    };
  }
}
