class MenuDietPlan {
  String? menuId;
  String? dietPlanId;
  String? id;
  String? createdBy;
  String? createdDate;
  String? lastUpdatedBy;
  String? lastUpdatedDate;
  bool? isDeleted;

  MenuDietPlan({
    this.menuId,
    this.dietPlanId,
    this.id,
    this.createdBy,
    this.createdDate,
    this.lastUpdatedBy,
    this.lastUpdatedDate,
    this.isDeleted,
  });

  MenuDietPlan.fromJson(Map<String, dynamic> json) {
    menuId = json['menuId'];
    dietPlanId = json['dietPlanId'];
    id = json['id'];
    createdBy = json['createdBy'];
    createdDate = json['createdDate'];
    lastUpdatedBy = json['lastUpdatedBy'];
    lastUpdatedDate = json['lastUpdatedDate'];
    isDeleted = json['isDeleted'];
  }

  // Chuyển đổi sang JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['menuId'] = menuId;
    data['dietPlanId'] = dietPlanId;
    data['id'] = id;
    data['createdBy'] = createdBy;
    data['createdDate'] = createdDate;
    data['lastUpdatedBy'] = lastUpdatedBy;
    data['lastUpdatedDate'] = lastUpdatedDate;
    data['isDeleted'] = isDeleted;
    return data;
  }
  @override
  String toString() {
    return 'MenuDietPlan('
        'menuId: $menuId, '
        'dietPlanId: $dietPlanId, '
        'id: $id, '
        'createdBy: $createdBy, '
        'createdDate: $createdDate, '
        'lastUpdatedBy: $lastUpdatedBy, '
        'lastUpdatedDate: $lastUpdatedDate, '
        'isDeleted: $isDeleted'
        ')';
  }
}
