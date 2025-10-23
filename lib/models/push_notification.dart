import 'package:json_annotation/json_annotation.dart';

part 'push_notification.g.dart';

@JsonSerializable()
class PushNotification {
  final String id;
  final String title;
  final String message;
  final String? imageUrl;
  final Map<String, dynamic>? data;
  final List<String> targetAudience;
  final DateTime scheduledAt;
  final DateTime? expiresAt;
  final bool isSent;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PushNotification({
    required this.id,
    required this.title,
    required this.message,
    this.imageUrl,
    this.data,
    required this.targetAudience,
    required this.scheduledAt,
    this.expiresAt,
    required this.isSent,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PushNotification.fromJson(Map<String, dynamic> json) => _$PushNotificationFromJson(json);

  Map<String, dynamic> toJson() => _$PushNotificationToJson(this);

  PushNotification copyWith({
    String? id,
    String? title,
    String? message,
    String? imageUrl,
    Map<String, dynamic>? data,
    List<String>? targetAudience,
    DateTime? scheduledAt,
    DateTime? expiresAt,
    bool? isSent,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PushNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
      data: data ?? this.data,
      targetAudience: targetAudience ?? this.targetAudience,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      expiresAt: expiresAt ?? this.expiresAt,
      isSent: isSent ?? this.isSent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
