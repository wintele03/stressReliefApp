import 'dart:core';

import 'package:flutter/material.dart';
import 'alarmLogic.dart';
import 'createAlarm.dart';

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
        body: ListView.builder(
            itemCount: alarms.length,
            itemBuilder: (context, index) {
              final alarm = alarms[index];
              return ListTile(
                title: Text("Alarm ${index + 1}"),
                subtitle: Text('Time: ${alarm.hour}:${alarm.minutes}'),
              );
            }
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
}