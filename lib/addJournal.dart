import 'package:firstapp/Journal%20Entries/journalEntry.dart';
import 'package:firstapp/Journal%20Entries/subjectLine.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'journalApp.dart';
import 'package:firstapp/Colors.dart';

class MyJournalPage extends StatefulWidget {
  @override
  _MyJournalPageState createState() => _MyJournalPageState();
}

class _MyJournalPageState extends State<MyJournalPage> {
  final databaseReference = FirebaseFirestore.instance.collection("JournalEntries");
  TextEditingController getText = TextEditingController();
  TextEditingController getSubject = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.darkMode,
      appBar: AppBar(
        title: Text('My Journals', style: TextStyle(color: Colors.grey)),
        backgroundColor: appColors.Teal,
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
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter a Subject:',
                hintStyle: TextStyle(
                  color: Colors.white,
                )
              ),
                controller: getSubject,
                keyboardType: TextInputType.text,
                maxLines: 1
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter some text here:',
                  hintStyle: TextStyle(
                    color: Colors.white,
                  )
              ),
              controller: getText,
              keyboardType: TextInputType.multiline,
              maxLines: 10,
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
    DateTime now = DateTime.now();
    Subject s = new Subject("");
    String text = message;
    String subjectText = subject;

    if(subject.isEmpty && subjectText.isEmpty) {
      subjectText = now.month.toString() + " / " + now.day.toString() + " / " + now.year.toString();
    }

    s.setSubject(subjectText);

    if(message.isEmpty && text.isEmpty) {
      text = s.getSubject();
    }

    JournalEntry j = new JournalEntry(now, s, text, "");
    addToDatabase(j);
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