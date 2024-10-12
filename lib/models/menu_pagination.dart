class MenuPagination {
  final int pageNumber;
  final int pageSize;
  final String? sortField;
  final int? sortOrder;

  // Constructor
  MenuPagination({
    required this.pageNumber,
    required this.pageSize,
    required this.sortField,
    required this.sortOrder,
  });

  Map<String, dynamic> toJson() {
    return {
      "pageNumber": pageNumber,
      "pageSize": pageSize,
      "sortField": sortField,
      "sortOrder": sortOrder,
    };
  }

  factory MenuPagination.fromJson(Map<String, dynamic> json) {
    return MenuPagination(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      sortField: json['sortField'],
      sortOrder: json['sortOrder'],
    );
  }
}
