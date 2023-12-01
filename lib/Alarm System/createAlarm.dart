import 'dart:core';

import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_alarm_clock/flutter_alarm_clock.dart';
import 'alarmLogic.dart';
import 'RepeatAlarm.dart';

class CreateNewAlarm extends StatefulWidget {
  @override
  _CreateNewAlarm createState() => _CreateNewAlarm();
}

class _CreateNewAlarm extends State<CreateNewAlarm> {

  // create two text editing controllers
  // this allows for hours and minutes to be taken as input
  TextEditingController hourController = TextEditingController();
  TextEditingController minuteController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        backgroundColor: appColors.Blue,
        title: const Text('Information for new Alarm', style: TextStyle(
            color: appColors.Cream
        ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 100,
                ),
                Container(
                  height: 40,
                  width: 60,
                  decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: appColors.Blue,
                      borderRadius: BorderRadius.circular(11)
                  ),
                  child: Center(
                    child: TextField(
                      controller: hourController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  height: 40,
                  width: 60,
                  decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: appColors.Blue,
                      borderRadius: BorderRadius.circular(11)
                  ),
                  child: Center(
                    child: TextField(
                      controller: minuteController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.all(25),
              child: TextButton(
                child: const Text('Make New Alarm',
                style: TextStyle(
                  color: appColors.darkBlue
                ),),
                onPressed: () {
                  // Converts the time into an Int
                  int hour = int.parse(hourController.text);
                  int minutes = int.parse(minuteController.text);

                  // Adds alarm to the vector of alarms
                  addAlarm(hour, minutes);

                  FlutterAlarmClock.createAlarm(hour, minutes);

                  // Returns to all alarms screen after the alarm is created
                  Navigator.pop(context);
                },
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appColors.Blue
              ),
              child: Text('Repeat'),
              onPressed: (){
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (BuildContext context){
                      return RepeatAlarm();
                    }
                ));
              },
            )
          ],
        ),
      ),
    );
  }
}