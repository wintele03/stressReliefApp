
import 'package:firebase_core/firebase_core.dart';
import 'package:firstapp/Colors.dart';
import 'package:firstapp/Mood%20Tracking/moodData.dart';
import 'package:firstapp/Mood%20Tracking/moodGraphSelector.dart';
import 'package:flutter/material.dart';
import 'addMoods.dart';
import 'moodList.dart';


class MoodTracker extends StatefulWidget {
  @override
  _MoodTrackerState createState() => _MoodTrackerState();
}

class _MoodTrackerState extends State<MoodTracker> {
  final Future<FirebaseApp> _fbApp = Firebase.initializeApp();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        backgroundColor: appColors.Lavender,
        title: Text('Mood Tracker', style: TextStyle(
            color: appColors.Cream
        ),
        ),
      ),
      body: Center(
          child: Column(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                child: Text("Moods",style: const TextStyle(fontWeight: FontWeight.bold, color: appColors.Lavender), textScaleFactor: 4,)
                ,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.Lavender
                ),
                child: Text('Add Moods', style: TextStyle(
                color: appColors.Cream
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return AddMoods();
                  }));
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.Lavender
                ),
                child: Text('See Moods', style: TextStyle(
                    color: appColors.Cream
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return MoodsList();
                  }));
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.Lavender
                ),
                child: Text('Moods Graph', style: TextStyle(
                    color: appColors.Cream
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return moodGraphSelector();
                  }));
                },
              )
            ],
          )
      ),
    );
  }
}