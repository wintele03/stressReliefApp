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
            color: appColors.Cream
        ),
        ),
      ),
      body: Center (
          child: Column (
            children: <Widget> [
              SizedBox(
                height: 50,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.darkGreen
                ),
                child: Text ('Add Task', style: TextStyle(
                    color: appColors.Cream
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
                    backgroundColor: appColors.darkGreen
                ),
                child: Text ("View To Do List", style: TextStyle(
                    color: appColors.Cream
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