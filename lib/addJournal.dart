import 'package:firstapp/Journal%20Entries/journalEntry.dart';
import 'package:firstapp/Journal%20Entries/subjectLine.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'journalApp.dart';

class MyJournalPage extends StatefulWidget {
  @override
  _MyJournalPageState createState() => _MyJournalPageState();
}

List<Widget> textEntries = [];

class _MyJournalPageState extends State<MyJournalPage> {
  final databaseReference = FirebaseFirestore.instance.collection("JournalEntries");
  TextEditingController getText = TextEditingController();
  TextEditingController getSubject = TextEditingController();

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
            Padding(
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text("Add Journal Entry", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan), textScaleFactor: 3,),
            ),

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
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (BuildContext context) {
                        return MyJournalApp();
                      }));
                }
            ),
          ],
        ),
      ),
    );
  }

  addEntry(String subject, String message) {
    setState(() {
      Subject s = new Subject(subject);
      JournalEntry j = new JournalEntry(DateTime.now(), s, message);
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