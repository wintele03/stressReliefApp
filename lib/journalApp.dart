import 'package:firstapp/Journal%20Entries/journalEntry.dart';
import 'package:firstapp/Journal%20Entries/subjectLine.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MyJournalPage extends StatefulWidget {
  @override
  MyJournalPageState createState() => MyJournalPageState();
}

List<Subject> subjects = [];
List<JournalEntry> journalEntries = [];
List<Widget> textEntries = [];

class MyJournalPageState extends State<MyJournalPage> {

  TextEditingController getText = TextEditingController();
  TextEditingController getSubject = TextEditingController();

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
                TextField(
                  controller: getSubject,
                  keyboardType: TextInputType.text
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan
                  ),
                  child: Text('Submit Entry'),
                  onPressed: () {
                    addEntry(getSubject.text, getText.text);
                  }
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: textEntries,
                    )
                  )
                )
              ]
          )
        )
      )
    );
  }

  addEntry(String subject, String message) {
    setState(() {
      Subject s = new Subject(subject);
      JournalEntry j = new JournalEntry(DateTime.now(), s, message);
      journalEntries.add(j);
      subjects.add(s);
      Text entry = Text(
        j.toString(),
        style: TextStyle(fontSize: 25)
      );
      textEntries.add(entry);
    });
  }
}