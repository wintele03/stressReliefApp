import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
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

      return Scaffold(
        backgroundColor: appColors.Cream,
        appBar: AppBar(
          backgroundColor: appColors.Blue,
          title: const Text(title, style: TextStyle(
              color: appColors.Cream
          ),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            children: <Widget>[
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.Blue
                ),
                child: Text('Display Your Alarms', style: TextStyle(
                  color: appColors.Cream
                ),
                ),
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
          backgroundColor: appColors.Blue,
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return CreateNewAlarm();
            }));
          },
          child: const Icon(Icons.add,
          color: appColors.Cream,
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


