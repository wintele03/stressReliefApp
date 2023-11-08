import 'dart:core';

import 'package:firebase_core/firebase_core.dart';
import 'HomeworkAssignments.dart';
import 'ToDoList.dart';
import 'package:flutter/material.dart';
import 'homePage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(Home());
}
