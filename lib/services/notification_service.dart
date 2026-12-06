import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Shows LOCAL notifications (created by the app itself on the phone).
/// This is NOT remote push: no server or Firebase is involved.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _ready = false;

  /// Call once when the app starts.
  Future<void> init() async {
    try {
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      await _plugin.initialize(
        settings: const InitializationSettings(android: androidSettings),
      );

      // Android 13+ needs the user to allow notifications.
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();

      _ready = true;
    } catch (e) {
      // A notification problem must never crash the app.
      debugPrint('Notification setup failed: $e');
    }
  }

  Future<void> show({required String title, required String body}) async {
    if (!_ready) return;
    try {
      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          'order_updates',
          'Order updates',
          channelDescription: 'Demo order notifications',
          importance: Importance.high,
          priority: Priority.high,
        ),
      );
      await _plugin.show(
        id: DateTime.now().millisecondsSinceEpoch & 0x7fffffff,
        title: title,
        body: body,
        notificationDetails: details,
      );
    } catch (e) {
      debugPrint('Could not show notification: $e');
    }
  }
}
