class NotificationModel {
  final String title;
  final String message;
  final bool isRead;

  NotificationModel({
    required this.title,
    required this.message,
    this.isRead = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      title: json['title'] ?? 'No Title',
      message: json['message'] ?? 'No Message',
      isRead: json['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'message': message,
      'isRead': isRead,
    };
  }
}
