import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'createAlarm.dart';
import 'displayAlarms.dart';

class AlarmApp extends StatefulWidget {
  @override
  _AlarmApp createState() => _AlarmApp();
}

class _AlarmApp extends State<AlarmApp> {

  @override
  Widget build(BuildContext context) {
    const title = 'All Alarms';

    return MaterialApp(
      title: (title),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(title),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            children: <Widget>[
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue
                ),
                child: Text('Display Your Alarms'),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return DisplayAlarms();
                  }));
                },
              )
            ],
          )
        ),




        floatingActionButtonLocation:
        FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return CreateNewAlarm();
            }));
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Future<void> getAlarms() async {
    await FirebaseFirestore.instance.collection('Alarms').get().then(
        (querySnapshot) {
          for (var docSnapshot in querySnapshot.docs) {
            print('${docSnapshot.id} => ${docSnapshot.data()}');

          }
        }
    );
    setState(() {

    });
  }
}


