import 'package:firstapp/addJournal.dart';
import 'package:flutter/material.dart';


class MyJournalApp extends StatefulWidget {
  @override
  _MyJournalAppState createState() => _MyJournalAppState();
}

class _MyJournalAppState extends State<MyJournalApp> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('MyJournalApp'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
              children: <Widget>[
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan
                  ),

                  child: Text('Add Journal Entry'),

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

                child: Text('Add Journal Entry'),

                onPressed: () {
                  /*Navigator.of(context).push(MaterialPageRoute(
                  builder: (BuildContext context) {
                    return MyJournalEntries();
                  }));*/
                }

                ),
              ],
          )
        )
      );
    }
  }