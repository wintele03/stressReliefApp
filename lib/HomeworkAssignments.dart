import 'dart:core';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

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
                      return AddHomework();
                    }));
                  },
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.Yellow
                ),
                child: Text ("View Homework Assignments", style: TextStyle(
                    color: appColors.deepBlue
                ),),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return HomeworkAssignmentsList();
                  }));
                },
              )
            ],
          )
        ),
      );
    }
  }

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
              color: appColors.deepBlue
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
                      color: appColors.deepBlue
                  ),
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
                      'Time (00:00): ', style: TextStyle(
                      color: appColors.deepBlue
                  ),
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
                      'Date (MM/DD/YYYY): ', style: TextStyle(
                      color: appColors.deepBlue
                  ),
                  ),
                  Container(
                    height: 40,
                    width: 60,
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
                    width: 60,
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
                          backgroundColor: appColors.Yellow
                      ),
                      child: Text('Add Homework Assignment', style: TextStyle(
                          color: appColors.deepBlue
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
              color: appColors.deepBlue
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
                              color: appColors.deepBlue
                          ),),
                          subtitle: Text(
                              homeworkAssignmentsList[index].dueDate, style: TextStyle(
                              color: appColors.deepBlue
                          ),
                          ),
                          trailing: Icon(
                            Icons.delete,
                            color: appColors.deepBlue,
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
      print('Video successfully deleted!');
    });
  }
}

class HomeworkAssignment {
  String assignmentName;
  String dueDate;
  String documentID;

  HomeworkAssignment(this.assignmentName,this.dueDate, this.documentID);
}