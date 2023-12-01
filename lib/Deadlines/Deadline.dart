

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:firstapp/Colors.dart';
import 'addDeadline.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'deadlineList.dart';

class Deadlines extends StatefulWidget {
  @override
  _DeadlinesState createState() => _DeadlinesState();
}

class _DeadlinesState extends State<Deadlines> {
  final Future<FirebaseApp> _fbApp = Firebase.initializeApp();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        backgroundColor: appColors.Orange,
        title: Text('Upcoming Deadlines',
          style: TextStyle(
              color: appColors.Cream
          ),
        ),
      ),
      body: Center(
          child: Column(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                child: Text("Deadlines",style: const TextStyle(fontWeight: FontWeight.bold, color: appColors.Orange), textScaleFactor: 4,)
                ,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.Orange
                ),
                child: Text('Add Deadlines',style: TextStyle(
                  color: appColors.Cream
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return AddDeadLines();
                  }));
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.Orange
                ),
                child: Text('See Deadlines',style: TextStyle(
                    color: appColors.Cream
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return DeadlinesList();
                  }));
                },
              )
            ],
          )
      ),
    );
  }
}
