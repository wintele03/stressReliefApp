import 'package:firstapp/Journal%20Entries/journalEntry.dart';
import 'package:flutter/material.dart';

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
        appBar: AppBar(
          title: Text('Journal Entry'),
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

              Column(
                children: <Text>[
                 Text(_getTime(widget.displayedJournal.getEntryDate())),
                ]
              ),

              Column(
                children: <Text>[
                  Text(widget.displayedJournal.getEntryText()),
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