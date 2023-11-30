import 'package:firstapp/journalEntry.dart';
//import 'package:firstapp/subjectLine.dart';
import 'package:flutter/material.dart';

class MyJournalPage extends StatefulWidget {
  @override
  MyJournalPageState createState() => MyJournalPageState();
}

List<JournalEntry> journalEntries = [];
List<Widget> textEntries = [];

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
                    addEntry(getText.text);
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

  addEntry(String message) {
    setState(() {
      JournalEntry j = new JournalEntry(DateTime.now(), message);
      journalEntries.add(j);
      String text = j.getEntryDate().toString() + ": " + j.getEntryText();
      Text entry = Text(
        text,
        style: TextStyle(fontSize: 25)
      );
      textEntries.add(entry);
    });
  }
}