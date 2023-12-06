import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddHomework extends StatefulWidget {
  @override
  _AddHomeworkState createState() => _AddHomeworkState();
}

class _AddHomeworkState extends State<AddHomework> {
  final databaseReference = FirebaseFirestore.instance.collection('Homework_Assignments');
  TextEditingController nameController = TextEditingController();
  TextEditingController hourController = TextEditingController();
  TextEditingController minuteController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  TextEditingController yearController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.Cream,
        appBar: AppBar(
          backgroundColor: appColors.Yellow,
          iconTheme: IconThemeData(
            color: appColors.deepBlue,
          ),
          title: Text('Add Homework Assignments', style: TextStyle(
              color: appColors.deepBlue,
            fontWeight: FontWeight.bold,
          ),
          ),
        ),

        body: Center(
            child: Column(children: <Widget>[
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Title of Homework Assignment: ', style: TextStyle(
                      color: appColors.deepBlue,
                      fontWeight: FontWeight.bold,
                  ),
                  ),
                  Container(
                    height: 40,
                    width: 140,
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
                    'Time (00:00): ', style: TextStyle(
                      color: appColors.deepBlue,
                      fontWeight: FontWeight.bold,
                  ),
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    child: Center(
                      child: TextField(
                        controller: hourController,
                        keyboardType: TextInputType.datetime,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                      height: 40,
                      width: 40,
                      child: Center(
                        child: TextField(
                          controller: minuteController,
                          keyboardType: TextInputType.datetime,
                        ),
                      )
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Date (MM/DD/YYYY): ', style: TextStyle(
                      color: appColors.deepBlue,
                      fontWeight: FontWeight.bold,
                  ),
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    child: Center(
                      child: TextField(
                        controller: monthController,
                        keyboardType: TextInputType.datetime,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    height: 40,
                    width: 40,
                    child: Center(
                      child: TextField(
                        controller: dayController,
                        keyboardType: TextInputType.datetime,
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
                          keyboardType: TextInputType.datetime,
                        ),
                      )
                  )
                ],
              ),
              SizedBox(
                height: 25,
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.Yellow,
                          fixedSize: Size(250, 40),
                      ),
                      child: Text('Add Homework Assignment', style: TextStyle(
                          color: appColors.deepBlue,
                          fontWeight: FontWeight.bold,
                      ),
                      ),
                      onPressed: () {
                        DateTime homeworkAssignment = DateTime(int.parse(yearController.text),int.parse(monthController.text.toString()), int.parse(dayController.text.toString()), int.parse(hourController.text.toString()), int.parse(minuteController.text.toString()));
                        if (DateTime.now().isBefore(homeworkAssignment)) {
                          writeHomeworkAssignment(homeworkAssignment, nameController.text);
                        }
                        else {
                          print ("Due date for homework assignment must be in the future");
                        }
                        nameController.clear();
                        hourController.clear();
                        monthController.clear();
                        minuteController.clear();
                        dayController.clear();
                        yearController.clear();
                      },
                    ),
                  ]
              )
            ],
            )
        )
    );
  }

  void writeHomeworkAssignment(DateTime dueDate, String assignmentName) {
    final data = {"Due Date": dueDate.toString(), "Assignment Name": assignmentName};
    databaseReference.add(data);
  }
}