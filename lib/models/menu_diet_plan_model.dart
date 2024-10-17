class MenuDietPlanModel {
  String? menuId;
  String? dietPlanId;

  MenuDietPlanModel({this.menuId, this.dietPlanId});

  MenuDietPlanModel.fromJson(Map<String, dynamic> json) {
    menuId = json['menuId'];
    dietPlanId = json['dietPlanId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['menuId'] = this.menuId;
    data['dietPlanId'] = this.dietPlanId;
    return data;
  }
}
