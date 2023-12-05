import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:firstapp/Youtube%20Videos/youtubeMenuScreen.dart';
import 'package:firstapp/journalApp.dart';
import 'package:firstapp/Mood%20Tracking/moodTracker.dart';
import 'Alarm System/alarmApp.dart';
import 'HomeworkAssignments/HomeworkAssignments.dart';
import 'ToDoList/ToDoList.dart';
import 'package:flutter/material.dart';
import 'Deadlines/Deadline.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firstapp/main.dart';
import 'package:flutter/material.dart';
import 'package:firstapp/journalApp.dart';
import 'Alarm System/alarmApp.dart';
import 'HomeworkAssignments/HomeworkAssignments.dart';
import 'ToDoList/ToDoList.dart';
import 'Youtube Videos/youtubeVideoApp.dart';
import 'NotificationService.dart';



class Home extends StatelessWidget {

  void initState() {
    LocalNotificationService.initialize();
    BuildContext? context;
    LocalNotificationService.messageListener(context!);
    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
    FirebaseMessaging.instance.getInitialMessage().then((message){
      print("Initial Message ${message.toString()}");
    });
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      print("Message on App opened ${event.toString()}");
    });
    FirebaseMessaging.onMessage.listen((event) {
      print("Message when it is in termination mode ${event.toString()}");
      if (event.notification != null) {
        LocalNotificationService.display(event);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
          primaryColor: Colors.green,
        ),
        home: Builder(
            builder: (context) => Scaffold(
              backgroundColor: appColors.Cream,
              appBar: AppBar(
                backgroundColor: appColors.darkCream,
              ),
              body: Center(
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(top: 50.0, bottom: 30.0),
                        child: Text("Stress Free",style: const TextStyle(fontWeight: FontWeight.bold, color: appColors.darkBlue), textScaleFactor: 4,)
                        ,),
                      SizedBox(
                        width: 250,
                        height: 60,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Red
                          ),
                          icon: Icon(Icons.label, color: appColors.deepBlue),
                          label: Text('Youtube Videos', style:
                          TextStyle(
                              color: appColors.deepBlue
                          ),
                          ),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                              return YoutubeMenuScreen();
                            }));
                          },
                        ),
                      ),

                      SizedBox(height: 15),
                      SizedBox(
                        width: 250,
                        height: 60,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25.0)
                            ),
                              backgroundColor: appColors.Orange,
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                            ),
                            icon: Icon(Icons.pending_actions_sharp, color: appColors.deepBlue),
                            label: Text('Deadlines', style:
                            TextStyle(
                                color: appColors.deepBlue
                            ),
                            ),
                              onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                                    return Deadlines();
                                  }));
                              }
                        ),
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        width: 250,
                        height: 60,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25.0)
                          ),
                          backgroundColor: appColors.Yellow,
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        ),
                        icon: Icon(Icons.assignment_add, color: appColors.deepBlue),
                        label: Text('Homework Assignments', style:
                        TextStyle(
                            color: appColors.deepBlue
                        ),
                        ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (BuildContext context) {
                                return HomeworkAssignments();
                              }));
                        },
                      ),
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        width: 250,
                        height: 60,
                        child: ElevatedButton.icon (
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Green
                          ),
                          icon: Icon(Icons.format_list_bulleted_add, color: appColors.deepBlue),
                          label: Text('To-Do List', style:
                          TextStyle(
                              color: appColors.deepBlue
                          ),
                          ),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return ToDoList();
                                }));
                            },
                        ),
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        width: 250,
                        height: 60,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Teal
                          ),
                          icon: Icon(Icons.menu_book, color: appColors.deepBlue),
                          label: Text('Journal and Drawing', style:
                          TextStyle(
                              color: appColors.deepBlue
                          ),
                          ),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return MyJournalPage();
                                }));
                            },
                        ),
                      ),

                      SizedBox(height: 15),
                      SizedBox(
                        width: 250,
                        height: 60,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25.0)
                            ),
                            backgroundColor: appColors.Blue,
                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                          ),
                          icon: Icon(Icons.alarm, color: appColors.deepBlue),
                          label: Text('Alarms', style:
                          TextStyle(
                              color: appColors.deepBlue
                          ),
                          ),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                              return AlarmApp();
                            }));
                          },
                        ),
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        width: 250,
                        height: 60,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Lavender
                          ),
                          icon: Icon(Icons.psychology_sharp, color: appColors.deepBlue),
                          label: Text('Moods', style:
                          TextStyle(
                              color: appColors.deepBlue
                          ),
                          ),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return MoodTracker();
                                }));
                          },
                        ),
                      ),
                    ],
                  )
              ),
            )
        )
    );
  }
}