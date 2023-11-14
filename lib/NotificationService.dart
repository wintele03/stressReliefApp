import 'dart:core';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'DynamicDialog.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static void initialize(){
    const InitializationSettings initializationSettingsAndroid =
        InitializationSettings(
          android: AndroidInitializationSettings("@drawable/ic_launcher"));
    _notificationsPlugin.initialize(
        initializationSettingsAndroid,
        onDidReceiveNotificationResponse: (details) {
          if (details.input != null) {}
        },
    );
  }

  static Future<void> display(RemoteMessage message) async {
    try{
      print(message.notification!.android!.sound);
      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      NotificationDetails notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          message.notification!.android!.sound ?? "Channel Id",
          message.notification!.android!.sound ?? "Main Channel",
          groupKey: "gfg",
          color: Colors.blue,
          importance: Importance.max,
          sound:RawResourceAndroidNotificationSound(
            message.notification!.android!.sound ?? "gfg"),
          playSound: true,
          priority: Priority.high),
      );
      await _notificationsPlugin.show(id, message.notification?.title,
          message.notification?.body, notificationDetails, payload: message.data['route']);
    } catch (e){
      debugPrint(e.toString());
    }
  }

  static void messageListener(BuildContext context) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Got a message in the foreground');
      print('Message data: ${message.data}');
      if (message.notification != null){
        print(
            'Message also contained a notification:  so it will pop up ${message.notification?.body}');
        showDialog(
            context: context,
            // context: navigatorKey!.currentContext!,
            builder: ((BuildContext context) {
              return DynamicDialog(
                  title: message.notification?.title,
                  body: message.notification?.body);
            }));
      }
    });
  }
}

