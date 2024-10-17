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
    data['createdBy'] = this.createdBy;
    data['createdDate'] = this.createdDate;
    data['lastUpdatedBy'] = this.lastUpdatedBy;
    data['lastUpdatedDate'] = this.lastUpdatedDate;
    data['isDeleted'] = this.isDeleted;
    data['userId'] = this.userId;
    data['dateAssigned'] = this.dateAssigned;
    data['period'] = this.period;
    data['status'] = this.status;
    return data;
  }
}
