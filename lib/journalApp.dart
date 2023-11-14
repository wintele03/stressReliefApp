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
  final databaseReference = FirebaseFirestore.instance.collection("JournalEntries");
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
                  controller: getSubject,
                  keyboardType: TextInputType.text
                ),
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
                    addEntry(getSubject.text, getText.text);
                  }
                ),
              ],
           ),
          ),
        ),
    );
  }

  addEntry(String subject, String message) {
    setState(() {
      Subject s = new Subject(subject);
      JournalEntry j = new JournalEntry(DateTime.now(), s, message);
      journalEntries.add(j);
      subjects.add(s);
      addToDatabase(j);
    });
  }

  addToDatabase(JournalEntry j) {
    final data = ({
      'Date': j.getEntryDate().toString(),
      'Subject': j.getEntrySubject().getSubject(),
      'Text': j.getEntryText()
    });

    databaseReference.add(data);
  }
}