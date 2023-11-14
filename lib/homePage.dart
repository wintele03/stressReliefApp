import 'dart:core';
import 'dart:js';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firstapp/main.dart';
import 'package:flutter/material.dart';
import 'alarmApp.dart';
import 'Deadline.dart';

import 'package:firstapp/journalApp.dart';

import 'Alarm System/alarmApp.dart';
import 'HomeworkAssignments.dart';
import 'ToDoList.dart';
import 'Youtube Videos/youtubeVideoApp.dart';
import 'NotificationService.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
          primaryColor: Colors.green,
        ),
        home: Builder(
            builder: (context) => Scaffold(
              appBar: AppBar(
                title: Text("StressFree!"),
              ),
              body: Center(
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                        child: Text("StressFree!",style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green), textScaleFactor: 4,)
                        ,),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue
                        ),
                        child: Text('Alarm'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                            return AlarmApp();
                          }));
                        },
                      ),

        ElevatedButton(
    style: ElevatedButton.styleFrom(
    primary: Colors.green
    ),
    child: Text('Deadlines'),
    onPressed: () {
      Navigator.of(context).push(
          MaterialPageRoute(builder: (BuildContext context) {
            return Deadlines();
          }));
    }
    ),

                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue
                          ),
                          child: Text('Deadlines'),
                          onPressed: () {
                            Navigator.of(context).push(
                                MaterialPageRoute(builder: (BuildContext context) {
                                  return Deadlines();
                                }));
                          }
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue
                        ),
                        child: Text('Homework Assignments'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (BuildContext context) {
                                return HomeworkAssignments();
                              }));
                        },
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue
                        ),
                        child: Text('To-Do List'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (BuildContext context) {
                                return ToDoList();
                              }));
                        },
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue
                        ),
                        child: Text('Journal'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (BuildContext context) {
                                return MyJournalPage();
                              }));
                        },
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue
                        ),
                        child: Text('Youtube Videos'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                            return YoutubeVideoApp();
                          }));
                        },
                      ),

                    ],
                  )
              ),
            )
        )
    );
  }
  @override
  void initState() {
    LocalNotificationService.initialize();
    LocalNotificationService.messageListener(context as BuildContext);
    FirebaseMessaging.instance.getInitialMessage().then((message) {});
    FirebaseMessaging.onMessage.listen((message) {
      if (message.notification != null) {
        LocalNotificationService.display(message);
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print("on message opened app");
    });
    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      print("Initial Message ${message.toString()}");
    });
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      print("Message on App opened ${event.toString()}");
    });
    FirebaseMessaging.onMessage.listen((event) {
      print("Message when it is termination mode ${event.toString()}");
      if (event.notification != null) {
        LocalNotificationService.display(event);
      }
    });
  }
}
