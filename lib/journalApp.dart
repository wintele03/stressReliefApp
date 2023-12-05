import 'package:firstapp/drawingApp.dart';
import 'package:firstapp/drawingList.dart';
import 'package:flutter/material.dart';
import 'package:firstapp/addJournal.dart';
import 'package:firstapp/journalList.dart';


class MyJournalApp extends StatefulWidget {
  @override
  _MyJournalAppState createState() => _MyJournalAppState();
}

class _MyJournalAppState extends State<MyJournalApp> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color.fromRGBO(80, 80, 100, 1.0),
        appBar: AppBar(
          title: Text('My Journals'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
              children: <Widget>[

                Padding(
                    padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                    child: Text("Journal Entries", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan), textScaleFactor: 3,),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan
                  ),

                  child: Text('Add Journal Entries'),

                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (BuildContext context) {
                          return MyJournalPage();
                        }));
                  }
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan
                ),

                child: Text('Past Journal Entries'),

                onPressed: () {

                    Navigator.of(context).push(MaterialPageRoute(
                    builder: (BuildContext context) {
                      return JournalList();
                    }));
                  }
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan
                    ),

                    child: Text('Start Drawing'),

                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (BuildContext context) {
                            return DrawingApp();
                          }));
                    }
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan
                    ),

                    child: Text('Past Drawings'),

                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (BuildContext context) {
                            return DrawingList();
                          }));
                    }
                ),
              ],
          )
        )
      );
    }
  }