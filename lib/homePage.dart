import 'dart:core';

import 'package:firstapp/Youtube%20Videos/youtubeMenuScreen.dart';
import 'package:firstapp/Youtube%20Videos/youtubeVideoApp.dart';
import 'package:flutter/material.dart';
import 'Alarm System/alarmApp.dart';
import 'Deadline.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
          primaryColor: Colors.green,
        ),
        home: Builder(
            builder: (context) => Scaffold(
              appBar: AppBar(
                title: Text("StressFree!"),
              ),
              body: Center(
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                        child: Text("StressFree!",style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green), textScaleFactor: 4,)
                        ,),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue
                        ),
                        child: Text('Alarm'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                            return AlarmApp();
                          }));
                        },
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red
                        ),
                        child: Text('Youtube Videos'),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                            return YoutubeMenuScreen();
                          }));
                        },
                      ),
        ElevatedButton(
    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.green
    ),
    child: Text('Deadlines'),
    onPressed: () {
      Navigator.of(context).push(
          MaterialPageRoute(builder: (BuildContext context) {
            return Deadlines();
          }));
    }
    )
                    ],
                  )
              ),
            )
        )
    );
  }
}