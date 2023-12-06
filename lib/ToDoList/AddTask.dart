import 'dart:core';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class AddTask extends StatefulWidget {
  @override
  _AddTaskState createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final databaseReference = FirebaseFirestore.instance.collection('To-Do_List');
  TextEditingController nameController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  TextEditingController yearController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.Cream,
        appBar: AppBar(
          backgroundColor: appColors.darkGreen,
          title: Text('Add a Task', style: TextStyle(
              color: appColors.Cream,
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
                    'Name of Task: ', style: TextStyle(
                      color: appColors.deepGreen,
                      fontWeight: FontWeight.bold,
                  ),

                  ),
                  Container(
                    height: 40,
                    width: 160,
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
                    'Date (MM/DD/YYYY): ', style: TextStyle(
                      color: appColors.deepGreen,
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
                          backgroundColor: appColors.darkGreen,
                          fixedSize: Size(250, 40),
                      ),
                      child: Text('Add Task to Your To-Do List', style: TextStyle(
                          color: appColors.Cream,
                          fontWeight: FontWeight.bold,
                      ),
                      ),
                      onPressed: () {
                        DateTime Task = DateTime(int.parse(yearController.text),int.parse(monthController.text.toString()), int.parse(dayController.text.toString()));
                        if (DateTime.now().isBefore(Task)) {
                          writeToDoList(Task, nameController.text);
                        }
                        else {
                          print ("Due date for task must be in the future");
                        }
                        nameController.clear();
                        monthController.clear();
                        dayController.clear();
                        yearController.clear();
                      },
                    ),
                  ]
              )
            ],)
        )
    );
  }

  void writeToDoList(DateTime taskDueDate, String taskName) {
    final data = {"Task Due Date": taskDueDate.toString(), "Task Name": taskName};
    databaseReference.add(data);
  }

}