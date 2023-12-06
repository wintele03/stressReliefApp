import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  LocalNotificationService();

  final _localNotificationService = FlutterLocalNotificationsPlugin();

  void initialize() async {
    try {
      AndroidInitializationSettings androidInitializationSettings =
      AndroidInitializationSettings('ic_launcher');
      InitializationSettings settings = InitializationSettings(
        android: androidInitializationSettings,
      );

      await _localNotificationService.initialize(
        settings,
      );
    } catch (e) {
      print('Error initializing notifications: $e');
    }
  }

  Future<NotificationDetails> _notificationDetails() async {
    try {
      AndroidNotificationDetails androidNotificationDetails =
      AndroidNotificationDetails(
        'channelId',
        'channelName',
        channelDescription: 'description',
        importance: Importance.max,
        priority: Priority.max,
        playSound: true,
      );
      return NotificationDetails(android: androidNotificationDetails);
    } catch (e) {
      print('Error creating notification details: $e');
      return NotificationDetails();
    }
  }

  void showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    try {
      final details = await _notificationDetails();
      if (details != null) {
        await _localNotificationService.show(id, title, body, details);
      } else {
        print('Notification details are null');
      }
    } catch (e) {
      print('Error showing notification: $e');
    }
  }

  void triggerNotification() {
    initialize();
    showNotification(
      id: 0,
      title: 'Stress Free!',
      body: 'Remember to de-stress throughout your day!',
    );
  }
}