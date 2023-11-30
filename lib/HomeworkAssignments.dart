import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'dart:math';

class HomeworkAssignments extends StatefulWidget {
  @override  _HomeworkAssignmentsState createState() => _HomeworkAssignmentsState();
}


class _HomeworkAssignmentsState extends State<HomeworkAssignments> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
          appBar: AppBar(
            backgroundColor: appColors.Yellow,
            title: Text("Homework Assignments", style: TextStyle(
              color: appColors.deepBlue
            ),
            ),
          ),
          body: Center (
            child: Column (
              children: <Widget> [
                SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.Yellow
                  ),
                  child: Text ('Add Homework Assignments', style: TextStyle(
                    color: appColors.deepBlue
                  ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return addHomework();
                    }));
                  },
                )
              ],
            )
          ),
        );
      }
}

class addHomework extends StatefulWidget {
  @override
  _addHomeworkState createState() => _addHomeworkState();
}

class _addHomeworkState extends State<addHomework> {
  TextEditingController nameController = TextEditingController();
  TextEditingController hourController = TextEditingController();
  TextEditingController minuteController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  TextEditingController yearController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Add Homework Assignments'),
        ),

        body: Center(
            child: Column(children: <Widget>[
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'Title of Homework Assignment: '
                  ),
                  Container(
                    height: 40,
                    width: 60,
                    child: Center(
                      child: TextField(
                        controller: nameController,
                        keyboardType: TextInputType.name,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'Time (00:00): '
                  ),
                  Container(
                    height: 40,
                    width: 60,
                    child: Center(
                      child: TextField(
                        controller: hourController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                      height: 40,
                      width: 60,
                      child: Center(
                        child: TextField(
                          controller: minuteController,
                          keyboardType: TextInputType.number,
                        ),
                      )
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'Date (MM/DD/YYYY): '
                  ),
                  Container(
                    height: 40,
                    width: 60,
                    child: Center(
                      child: TextField(
                        controller: monthController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    height: 40,
                    width: 60,
                    child: Center(
                      child: TextField(
                        controller: dayController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                      height: 40,
                      width: 60,
                      child: Center(
                        child: TextField(
                          controller: yearController,
                          keyboardType: TextInputType.number,
                        ),
                      )
                  )
                ],
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          primary: Colors.blue
                      ),
                      child: Text('Add Homework Assignment'),
                      onPressed: () {
                        print(hourController.text);
                        print(minuteController.text);
                        print(monthController.text);
                        print(dayController.text);
                        print(yearController.text);
                      },
                    ),
                  ]
              )
            ],)
        )
    );
  }

 /* void viewHomeworkAssignments(DateTime dueDate, String assignmentName) {
    final data = {"Due Date" : dueDate.toString(), "Assignment Name": assignmentName};
    databaseReference.add(data);
  }
}

class ViewHomeworkAssignments extends StatefulWidget {
  @override
  _ViewHomeworkAssignmentsState createState() => _ViewHomeworkAssignmentsState();
}

class _ViewHomeworkAssignmentsState extends State<HomeworkAssignments> {
  final databaseReference = FirebaseFirestore.instance.collection('')*/
}