import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:table_calendar/table_calendar.dart';

class HomeworkAssignmentsList extends StatefulWidget {
  @override
  _HomeworkAssignmentsListState createState() => _HomeworkAssignmentsListState();
}

class _HomeworkAssignmentsListState extends State<HomeworkAssignmentsList> {
  final databaseReference = FirebaseFirestore.instance.collection(
      'Homework Assignments');
  List<HomeworkAssignment> homeworkAssignmentsList = [];

  @override
  void initState() {
    getHomeworkAssignments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.darkCream,
        appBar: AppBar(
          iconTheme: IconThemeData(
              color: appColors.deepBlue
          ),
          backgroundColor: appColors.Yellow,
          title: Text('Homework Assignments Due: ', style: TextStyle(
              color: appColors.deepBlue,
              fontWeight: FontWeight.bold,
          ),
          ),
        ),
        body:
        ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: homeworkAssignmentsList.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(
                          tileColor: appColors.Cream,
                          title: Text(
                            homeworkAssignmentsList[index].assignmentName, style: TextStyle(
                              color: appColors.deepBlue,
                              fontSize: 18,
                          ),),
                          subtitle: Text(
                            homeworkAssignmentsList[index].dueDate, style: TextStyle(
                              color: appColors.deepBlue,
                              fontSize: 16,
                          ),
                          ),
                          trailing: Icon(
                            Icons.delete,
                            color: appColors.deepBlue,
                            size: 25,
                          ),
                          onTap: ()  {
                            setState(() {
                              print(homeworkAssignmentsList[index].documentID);
                              removeAssignmentFromDatabase(index);
                              getHomeworkAssignments();
                            });
                            /*setState(() {
                            });*/
                          },
                        )
                      ]
                  )
              );
            }
        )
    );
  }

  Future<void> getHomeworkAssignments() async {
    homeworkAssignmentsList.clear();
    await FirebaseFirestore.instance.collection("Homework_Assignments")
        .get()
        .then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          homeworkAssignmentsList.add(HomeworkAssignment(
              docSnapshot.get('Assignment Name').toString(),
              docSnapshot.get('Due Date').toString(),
              docSnapshot.id));
        }
      },
    );
    setState(() {});
  }

  void removeAssignmentFromDatabase(int index) {
    FirebaseFirestore.instance.collection('Homework_Assignments').doc(homeworkAssignmentsList[index].documentID).delete().then((_) {
      print('Homework Assignment Deleted');
    });
  }
}

class HomeworkAssignment {
  String assignmentName;
  String dueDate;
  String documentID;

  HomeworkAssignment(this.assignmentName,this.dueDate, this.documentID);
}