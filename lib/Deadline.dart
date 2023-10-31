
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Deadlines extends StatefulWidget {
  @override
  _DeadlinesState createState() => _DeadlinesState();
}

class _DeadlinesState extends State<Deadlines> {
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('add deadlines here: '),
      ),
    );
  }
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