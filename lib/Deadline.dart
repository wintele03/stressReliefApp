
import 'dart:html';

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'dart:math';
//import 'package:flutter_alarm_clock/flutter_alarm_clock.dart';

class Deadlines extends StatefulWidget {
  @override
  _DeadlinesState createState() => _DeadlinesState();
}

class _DeadlinesState extends State<Deadlines> {
  final Future<FirebaseApp> _fbApp = Firebase.initializeApp();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Upcoming deadlines'),
      ),
      body: Center(
          child: Column(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                child: Text("Deadlines",style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green), textScaleFactor: 4,)
                ,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    primary: Colors.green
                ),
                child: Text('add Deadlines'),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return addDeadlines();
                  }));
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    primary: Colors.green
                ),
                child: Text('see Deadlines'),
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
class addDeadlines extends StatefulWidget {
  @override
  _addDeadlinesState createState() => _addDeadlinesState();
}

class _addDeadlinesState extends State<addDeadlines> {
  final databaseReference = FirebaseFirestore.instance.collection('deadlines');
  TextEditingController hourController = TextEditingController();
  TextEditingController minuteController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('add deadlines here: '),
      ),
      body: Center(
        child:Column(children: <Widget>[
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Time:(24-hour, minute) '
              ),
              Container(
                height: 40,
                width: 60,
                child: Center(
                  child:TextField(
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
                  'Date: (month, day, year) '
              ),
              Container(
                height: 40,
                width: 60,
                child: Center(
                  child:TextField(
                    controller: monthController,
                    keyboardType: TextInputType.number,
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
                      keyboardType: TextInputType.number,
                    ),
                  )
              ),
              SizedBox(width: 20),
              Container(
                  height: 40,
                  width: 60,
                  child: Center(
                    child: TextField(
                      controller: yearController,
                      keyboardType: TextInputType.number,
                    ),
                  )
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  'Deadline name: '
              ),
              Container(
                height: 40,
                width: 60,
                child: Center(
                  child:TextField(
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
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  primary: Colors.green
              ),
              child: Text('add Deadlines'),
              onPressed: () {

                DateTime deadline = DateTime(int.parse(yearController.text),int.parse(monthController.text), int.parse(dayController.text), int.parse(hourController.text), int.parse(minuteController.text));
              if (DateTime.now().isBefore(deadline)){
                //using the database's count, new entries will never write over other entries
                writeDeadline(int.parse(databaseReference.count().toString()), deadline, nameController.text);
              }
              else{
                print('deadline must be in the future');
              }
                },
            ),
      ]
          )

        ],)
      )
    );
  }
  void writeDeadline(int doc, DateTime time, String name){
    databaseReference.doc(doc.toString()).set({"Time": time.toString(), "Name" : name});
  }

}

class deadLines{



}

class DeadlinesList extends StatefulWidget {
  @override
  _DeadlinesListState createState() => _DeadlinesListState();
}

class _DeadlinesListState extends State<DeadlinesList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Upcoming deadlines'),
      ),
    );
  }
}