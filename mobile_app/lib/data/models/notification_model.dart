import '../../domain/entities/notification.dart';

class NotificationModel extends NotificationEntity {
  NotificationModel({
    required String id,
    required String userId,
    String? userType,
    String? type,
    String? title,
    String? body,
    Map<String, dynamic>? data,
    bool? isRead,
    DateTime? createdAt,
  }) : super(
          id: id,
          userId: userId,
          userType: userType,
          type: type,
          title: title,
          body: body,
          data: data,
          isRead: isRead,
          createdAt: createdAt,
        );

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as String,
      userId: json['userId'] as String? ?? json['user_id'] as String? ?? '',
      userType: json['userType'] as String? ?? json['user_type'] as String?,
      type: json['type'] as String?,
      title: json['title'] as String?,
      body: json['body'] as String?,
      data: json['data'] as Map<String, dynamic>?,
      isRead: json['isRead'] as bool? ?? json['is_read'] as bool?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : json['created_at'] != null
              ? DateTime.parse(json['created_at'] as String)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userType': userType,
      'type': type,
      'title': title,
      'body': body,
      'data': data,
      'isRead': isRead,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  NotificationEntity toEntity() {
    return NotificationEntity(
      id: id,
      userId: userId,
      userType: userType,
      type: type,
      title: title,
      body: body,
      data: data,
      isRead: isRead,
      createdAt: createdAt,
    );
  }

  factory NotificationModel.fromEntity(NotificationEntity entity) {
    return NotificationModel(
      id: entity.id,
      userId: entity.userId,
      userType: entity.userType,
      type: entity.type,
      title: entity.title,
      body: entity.body,
      data: entity.data,
      isRead: entity.isRead,
      createdAt: entity.createdAt,
    );
  }
}
