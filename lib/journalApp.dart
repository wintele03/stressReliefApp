import 'package:firstapp/journalEntry.dart';
//import 'package:firstapp/subjectLine.dart';
import 'package:flutter/material.dart';

class JournalApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Journal App',
    );
  }
}

class MyJournalPage extends StatefulWidget {
  @override
  State<MyJournalPage> createState() => _MyJournalPageState();
}

class _MyJournalPageState extends State<MyJournalPage> {

  TextEditingController getText = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MyJournalApp"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(children: <Widget>[
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(11)),
                  child: Center(
                    child: TextField(
                      controller: getText,
                      keyboardType: TextInputType.multiline,
                  ),
              ),
          ),
      ],
    ),
    Container(
        margin: const EdgeInsets.all(25),
        child: TextButton(
          child: const Text(
            'Journal',
            style: TextStyle(fontSize: 12),
          ),
          onPressed: () {
            String textBox;

            textBox = getText.text;

            JournalEntry j = new JournalEntry(DateTime.now(), textBox);
            addJournal(j);
            },
          ),
        ),
      ])),
    );
  }
  
  late List <JournalEntry> _journals;

  void addJournal(JournalEntry j) {
    _journals.add(j);
  }
}