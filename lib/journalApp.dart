import 'package:firstapp/journalEntry.dart';
//import 'package:firstapp/subjectLine.dart';
import 'package:flutter/material.dart';

class MyJournalPage extends StatefulWidget {
  @override
  MyJournalPageState createState() => MyJournalPageState();
}

class MyJournalPageState extends State<MyJournalPage> {

  TextEditingController getText = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold (
        appBar: AppBar(
          title: Text('MyJournalApp'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
              children: <Widget>[
                TextField(
                  controller: getText,
                  keyboardType: TextInputType.multiline,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan
                  ),
                  child: Text('Submit Entry'),
                  onPressed: () {
                    JournalEntry j = new JournalEntry(DateTime.now(), getText.text);
                    addJournal(j);
                    print("yes");
                  }
                )
              ]
          )
        )
      )
    );
  }

  late List <JournalEntry> _journals;

  void addJournal(JournalEntry j) {
    _journals.add(j);
  }
}