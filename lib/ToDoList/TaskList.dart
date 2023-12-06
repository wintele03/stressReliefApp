import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskList extends StatefulWidget {
  @override
  _TaskListState createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  final databaseReference = FirebaseFirestore.instance.collection(
      'To-Do_List');
  List<Task> taskList = [];

  @override
  void initState() {
    getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.darkCream,
        appBar: AppBar(
          iconTheme: IconThemeData(
              color: appColors.Cream
          ),
          backgroundColor: appColors.darkGreen,
          title: Text('Tasks I Need To Complete: ', style: TextStyle(
              color: appColors.Cream,
              fontWeight: FontWeight.bold,
          ),
          ),
        ),
        body:
        ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: taskList.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        CheckboxListTile(
                          tileColor: appColors.Cream,
                          title: Text(
                            taskList[index].taskName, style: TextStyle(
                              color: appColors.darkGreen,
                              fontSize: 20,
                          ),),
                          subtitle: Text(
                            taskList[index].taskDueDate, style: TextStyle(
                              color: appColors.darkGreen,
                              fontSize: 16,
                          ),
                          ),
                          controlAffinity:
                          ListTileControlAffinity.leading,
                          value: taskList[index]._checked,
                          onChanged: (bool? value) {
                            setState(() {
                              taskList[index]._checked = value;
                            });
                          },
                          activeColor: appColors.darkGreen,
                          checkColor: appColors.Cream,
                          secondary: IconButton(
                            icon: Icon(Icons.delete, size: 25),
                            color: appColors.darkGreen,
                          onPressed: ()  {
                            setState(() {
                              print(taskList[index].documentID);
                              removeTaskFromDatabase(index);
                              getTasks();
                            });
                          },
                        ),
                        )
                      ]
                  )
              );
            }
        )
    );
  }

  Future<void> getTasks() async {
    taskList.clear();
    await FirebaseFirestore.instance.collection('To-Do_List')
        .get()
        .then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          taskList.add(Task(
              docSnapshot.get('Task Name').toString(),
              docSnapshot.get('Task Due Date').toString(),
              docSnapshot.id));
        }
      },
    );
    setState(() {});
  }

  void removeTaskFromDatabase(int index) {
    FirebaseFirestore.instance.collection('To-Do_List').doc(taskList[index].documentID).delete().then((_) {
      print('Task Has Been Deleted from the ToDo List');
    });
  }
}

class Task {
  String taskName;
  String taskDueDate;
  String documentID;
  bool? _checked = false;

  Task(this.taskName,this.taskDueDate, this.documentID);
}