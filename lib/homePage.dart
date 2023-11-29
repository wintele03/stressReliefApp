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

class Home extends StatelessWidget {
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
                          icon: Icon(Icons.menu_book, color: appColors.deepBlue),
                          label: Text('Journal', style:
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