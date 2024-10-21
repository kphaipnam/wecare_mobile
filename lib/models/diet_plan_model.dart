import 'menu_diet.dart';

class DietPlanModel {
  String? id;
  String? createdBy;
  String? createdDate;
  String? lastUpdatedBy;
  String? lastUpdatedDate;
  bool? isDeleted;
  String? userId;
  String? dateAssigned;
  String? period;
  int? status;
  List<MenuDietPlan>? menuDietPlans;

  DietPlanModel({
    this.id,
    this.createdBy,
    this.createdDate,
    this.lastUpdatedBy,
    this.lastUpdatedDate,
    this.isDeleted,
    this.userId,
    this.dateAssigned,
    this.period,
    this.status,
    this.menuDietPlans,
  });

  DietPlanModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
    lastUpdatedBy = json['lastUpdatedBy'];
    lastUpdatedDate = json['lastUpdatedDate'];
    isDeleted = json['isDeleted'];
    userId = json['userId'];
    dateAssigned = json['dateAssigned'];
    period = json['period'];
    status = json['status'];
    if (json['menuDietPlans'] != null) {
      menuDietPlans = (json['menuDietPlans'] as List?)
              ?.map((e) => MenuDietPlan.fromJson(e))
              .toList() ??
          [];
    }
  }

  Map<String, dynamic> toJsonAdd() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['dateAssigned'] = this.dateAssigned;
    data['period'] = this.period;
    data['status'] = this.status;
    return data;
  }

  Map<String, dynamic> toJsonUpdate() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['dateAssigned'] = this.dateAssigned;
    data['period'] = this.period;
    data['status'] = this.status;
    return data;
  }

  @override
  String toString() {
    return 'DietPlanModel('
        'id: $id, '
        'createdBy: $createdBy, '
        'createdDate: $createdDate, '
        'lastUpdatedBy: $lastUpdatedBy, '
        'lastUpdatedDate: $lastUpdatedDate, '
        'isDeleted: $isDeleted, '
        'userId: $userId, '
        'dateAssigned: $dateAssigned, '
        'period: $period, '
        'status: $status'
        'menuDietPlan: $menuDietPlans'
        ')';
  }
}
