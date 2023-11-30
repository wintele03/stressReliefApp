import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:firstapp/Youtube%20Videos/youtubeMenuScreen.dart';
import 'package:firstapp/journalApp.dart';
import 'package:firstapp/Mood%20Tracking/moodTracker.dart';
import 'Alarm System/alarmApp.dart';
import 'HomeworkAssignments.dart';
import 'ToDoList.dart';
import 'package:flutter/material.dart';
import 'Deadlines/Deadline.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firstapp/main.dart';
import 'package:flutter/material.dart';
import 'package:firstapp/journalApp.dart';
import 'Alarm System/alarmApp.dart';
import 'HomeworkAssignments.dart';
import 'ToDoList.dart';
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
              body: Center(
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(top: 100.0, bottom: 20.0),
                        child: Text("StressFree!",style: const TextStyle(fontWeight: FontWeight.bold, color: appColors.darkBlue), textScaleFactor: 4,)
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
                      SizedBox(height: 100),
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25.0)
                            ),
                            backgroundColor: appColors.Red,
                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                          ),
                          icon: Icon(Icons.alarm, color: Colors.white70),
                          label: Text('Alarms'),
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                                return AlarmApp();
                              }));
                            },
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25.0)
                            ),
                              backgroundColor: appColors.Orange,
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                            ),
                            icon: Icon(Icons.pending_actions_sharp, color: Colors.white70),
                            label: Text('Deadlines'),
                              onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                                    return Deadlines();
                                  }));
                              }
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 250,
                        height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25.0)
                          ),
                          backgroundColor: appColors.Yellow,
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        ),
                        icon: Icon(Icons.assignment_add, color: Colors.white70),
                        label: Text('Homework Assignments'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (BuildContext context) {
                                return HomeworkAssignments();
                              }));
                        },
                      ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: ElevatedButton.icon (
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Green
                          ),
                          icon: Icon(Icons.format_list_bulleted_add, color: Colors.white70),
                          label: Text('To-Do List'),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return ToDoList();
                                }));
                            },
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Teal
                          ),
                          icon: Icon(Icons.menu_book, color: Colors.white70),
                          label: Text('Journal'),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return MyJournalPage();
                                }));
                            },
                        ),
                      ),

                      SizedBox(height: 10),
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Blue
                          ),
                          icon: Icon(Icons.label, color: Colors.white70),
                          label: Text('Youtube Videos'),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                              return YoutubeMenuScreen();
                            }));
                            },
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 250,
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0)
                              ),
                              backgroundColor: appColors.Lavender
                          ),
                          icon: Icon(Icons.psychology_sharp, color: Colors.white70),
                          label: Text('Moods'),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return MoodTracker();
                                }));
                          },
                        ),
                      ),

                      )],
                  )
              ),
            )
        )
    );
  }
}

