import 'dart:core';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'dart:math';

class ToDoList extends StatefulWidget {
  @override  _ToDoListState createState() => _ToDoListState();
}


class _ToDoListState extends State<ToDoList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To-Do List"),
      ),
      body: Center (
          child: Column (
            children: <Widget> [
              Padding (
                padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                child: Text("To-Do List", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black), textScaleFactor: 4,)
                ,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    primary: Colors.blue
                ),
                child: Text ('Add Task'),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return addTask();
                  }));
                },
              )
            ],
          )
      ),
    );
  }
}

class addTask extends StatefulWidget {
  @override
  _addTaskState createState() => _addTaskState();
}

class _addTaskState extends State<addTask> {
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
          title: Text('Add Task'),
        ),

        body: Center(
            child: Column(children: <Widget>[
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'Time: (hour, minute)'
                  ),
                  Container(
                    height: 40,
                    width: 60,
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
                      width: 60,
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
                      'Date: (month, day, year)'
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
                  Text(
                      'Title of Task: '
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
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          primary: Colors.blue
                      ),
                      child: Text('Add Task to To-Do List'),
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
}