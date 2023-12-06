import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'TaskList.dart';
import 'AddTask.dart';

class ToDoList extends StatefulWidget {
  @override  _ToDoListState createState() => _ToDoListState();
}

class _ToDoListState extends State<ToDoList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        backgroundColor: appColors.darkGreen,
        title: Text("To-Do List", style: TextStyle(
            color: appColors.Cream,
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
                    backgroundColor: appColors.darkGreen,
                    fixedSize: Size(250, 40),
                ),
                child: Text ('Add Task', style: TextStyle(
                    color: appColors.Cream,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return AddTask();
                  }));
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.darkGreen,
                    fixedSize: Size(250, 40),
                ),
                child: Text ("View To-Do List", style: TextStyle(
                    color: appColors.Cream,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                ),),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return TaskList();
                  }));
                },
              ),
            ],
          )
      ),
    );
  }
}