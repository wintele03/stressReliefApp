import 'dart:core';
import 'package:flutter/material.dart';
<<<<<<< HEAD
=======
import 'package:firebase_core/firebase_core.dart';
//import 'package:firebase_database/firebase_database.dart';
>>>>>>> 63ac86a9f3dd7bac8f45cc0371f72a5e0c246872
import 'package:flutter/cupertino.dart';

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
  TextEditingController monthController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  TextEditingController yearController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('To-Do List: Add a Task'),
        ),

        body: Center(
            child: Column(children: <Widget>[
              SizedBox(height: 30),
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
                      child: Text('Add Task to To-Do List'),
                      onPressed: () {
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