import 'package:firstapp/drawingApp.dart';
import 'package:firstapp/drawingList.dart';
import 'package:firstapp/homePage.dart';
import 'package:flutter/material.dart';
import 'package:firstapp/addJournal.dart';
import 'package:firstapp/journalList.dart';
import 'package:firstapp/Colors.dart';

class MyJournalApp extends StatefulWidget {
  @override
  _MyJournalAppState createState() => _MyJournalAppState();
}

class _MyJournalAppState extends State<MyJournalApp> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.darkMode,
        appBar: AppBar(
          title: Text('My Journals & Drawings', style: TextStyle(color: Colors.grey)),
          backgroundColor: appColors.Teal,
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
                      backgroundColor: Colors.cyan,
                      fixedSize: Size(200, 50)
                  ),

                  child: Text('Add Journal Entries', style: const TextStyle(fontWeight: FontWeight.bold)),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (BuildContext context) {
                          return MyJournalPage();
                        }));
                  }
                ),

                Divider(
                  height: 40,
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      fixedSize: Size(200, 50)
                ),

                child: Text('Past Journal Entries', style: const TextStyle(fontWeight: FontWeight.bold)),
                onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                    builder: (BuildContext context) {
                      return JournalList();
                    }));
                  }
                ),

                Divider(
                  height: 40,
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        fixedSize: Size(200, 50)
                    ),

                    child: Text('Start Drawing', style: const TextStyle(fontWeight: FontWeight.bold)),

                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (BuildContext context) {
                            return DrawingApp();
                          }));
                    }
                ),

                Divider(
                  height: 40,
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        fixedSize: Size(200, 50)
                    ),

                    child: Text('Past Drawings', style: const TextStyle(fontWeight: FontWeight.bold)),

                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (BuildContext context) {
                            return DrawingList();
                          }));
                    }
                ),

                Divider(
                  height: 200,
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        fixedSize: Size(200, 50)
                    ),

                    child: Text('Home', style: const TextStyle(fontWeight: FontWeight.bold)),

                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (BuildContext context) {
                            return Home();
                          }));
                    }
                ),
              ],
          )
        )
      );
    }
  }