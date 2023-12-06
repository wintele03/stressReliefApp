import 'package:firstapp/Journal%20Entries/journalEntry.dart';
import 'package:flutter/material.dart';
import 'package:firstapp/Colors.dart';

class DisplayJournal extends StatefulWidget {

  const DisplayJournal(this.displayedJournal);
  final JournalEntry displayedJournal;

  @override
  _DisplayJournalState createState() => _DisplayJournalState();
}

class _DisplayJournalState extends State<DisplayJournal> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.darkMode,
        appBar: AppBar(
          title: Text('Journal Entry', style: TextStyle(color: Colors.grey)),
          backgroundColor: appColors.Teal,
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            children: <Widget>[

              Padding(
                padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                child: Text(
                    widget.displayedJournal.getEntrySubject().getSubject(), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan), textScaleFactor: 3,
        ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                child: Text(
                  _getTime(widget.displayedJournal.getEntryDate()), style: const TextStyle(fontWeight: FontWeight.normal, color: Color.fromRGBO(160, 160, 200, 1.0)), textScaleFactor: 1,
                ),
              ),

              Column(
                children: <Text>[
                  Text(widget.displayedJournal.getEntryText(), style: const TextStyle(fontWeight: FontWeight.normal, color: Colors.white), textScaleFactor: 1),
                ]
              )
            ],
          )
        )
    );
  }
}

String _getTime(DateTime t) {
  String output = "";
  output += t.month.toString()
  + " / "
  + t.day.toString()
  + " / "
  + t.year.toString();

  return output;
}