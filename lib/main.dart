import 'dart:core';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'homePage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(Home());

  FirebaseMessaging.onBackgroundMessage(backgroundHandler);
}

Future backgroundHandler(RemoteMessage msg) async{}

