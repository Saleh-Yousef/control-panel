import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musaned_control_pannel/models/push_notification.dart';

class PushNotificationService extends StateNotifier<List<PushNotification>> {
  PushNotificationService() : super([]) {
    _loadInitialData();
  }

  void _loadInitialData() {
    state = [
      PushNotification(
        id: '1',
        title: 'Welcome to Musaned!',
        message: 'Thank you for downloading our app. Enjoy the new features!',
        targetAudience: ['all'],
        scheduledAt: DateTime.now().subtract(const Duration(days: 1)),
        isSent: true,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      PushNotification(
        id: '2',
        title: 'New Update Available',
        message: 'We\'ve added exciting new features. Update now!',
        targetAudience: ['all'],
        scheduledAt: DateTime.now().add(const Duration(hours: 2)),
        isSent: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
    ];
  }

  void addNotification(PushNotification notification) {
    state = [...state, notification];
  }

  void updateNotification(String id, PushNotification updatedNotification) {
    state = state.map((notification) => notification.id == id ? updatedNotification : notification).toList();
  }

  void deleteNotification(String id) {
    state = state.where((notification) => notification.id != id).toList();
  }

  void markAsSent(String id) {
    state = state.map((notification) {
      if (notification.id == id) {
        return notification.copyWith(isSent: true, updatedAt: DateTime.now());
      }
      return notification;
    }).toList();
  }

  Future<void> sendNotification(String id) async {
    // TODO: Implement actual push notification sending
    // Example API call:
    // await dio.post('/api/push/send', data: {
    //   'notificationId': id,
    // });

    markAsSent(id);
  }

  Future<void> sendNotificationNow(PushNotification notification) async {
    // TODO: Implement immediate sending
    // await dio.post('/api/push/send-now', data: notification.toJson());

    addNotification(notification.copyWith(id: DateTime.now().millisecondsSinceEpoch.toString(), isSent: true, createdAt: DateTime.now(), updatedAt: DateTime.now()));
  }

  List<PushNotification> getScheduledNotifications() {
    return state.where((notification) => !notification.isSent).toList();
  }

  List<PushNotification> getSentNotifications() {
    return state.where((notification) => notification.isSent).toList();
  }
}

final pushNotificationProvider = StateNotifierProvider<PushNotificationService, List<PushNotification>>((ref) => PushNotificationService());
