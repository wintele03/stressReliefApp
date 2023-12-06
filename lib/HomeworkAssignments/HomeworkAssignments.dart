import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';

import 'AddHomework.dart';
import 'HomeworkAssignmentsList.dart';

class HomeworkAssignments extends StatefulWidget {
  @override
  _HomeworkAssignmentsState createState() => _HomeworkAssignmentsState();
}


class _HomeworkAssignmentsState extends State<HomeworkAssignments> {
  final Future<FirebaseApp> _fbApp = Firebase.initializeApp();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
          appBar: AppBar(
            iconTheme: IconThemeData(
              color: appColors.deepBlue
            ),
            backgroundColor: appColors.Yellow,
            title: Text("Homework Assignments", style: TextStyle(
              color: appColors.deepBlue,
              fontWeight: FontWeight.bold,
            ),
            ),
          ),
          body: Center (
            child: Column (
              children: <Widget> [
                SizedBox(height: 60),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.Yellow,
                      fixedSize: Size(250, 40),
                  ),
                  child: Text ('Add Homework Assignments', style: TextStyle(
                    color: appColors.deepBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                      return AddHomework();
                    }));
                  },
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.Yellow,
                      fixedSize: Size(250, 40),
                ),
                child: Text ("View Homework Assignments", style: TextStyle(
                    color: appColors.deepBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                ),),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return HomeworkAssignmentsList();
                  }));
                },
              ),
            ],
          )
        ),
      );
    }
  }