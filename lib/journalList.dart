import 'package:firstapp/Journal%20Entries/journalEntry.dart';
import 'package:firstapp/Journal%20Entries/subjectLine.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'displayJournal.dart';

class JournalList extends StatefulWidget {
  @override
  _JournalListState createState() => _JournalListState();

}

class _JournalListState extends State<JournalList> {
  final databaseReference = FirebaseFirestore.instance.collection('JournalEntries');
  List<JournalEntry> entryList = [];
  @override
  void initState() {
    super.initState();
    getJournalEntries();
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
        appBar: AppBar(
          title: Text('Your past Journal Entries: '),
        ),
        body:
        ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: entryList.length,
            itemBuilder: (BuildContext context, int i) {
              return Card(
                  child: Column(
                      children: <Widget>[

                        Padding(
                          padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                          child: Text("Past Journal Entries", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan), textScaleFactor: 3,),
                        ),

                        ListTile(
                          title: Text(entryList[i].getEntrySubject().getSubject()),
                        ),
                        TextButton(
                            child: const Text('View'),
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return DisplayJournal(entryList[i]);
                                  }));
                            }
                        ),
                      ]
                  )
              );
            }
        )

    );

  }

  JournalEntry _createJournalEntry(String date, String subject, String text) {
    JournalEntry _j = new JournalEntry(DateTime.parse(date), Subject(subject), text);
    return _j;
  }


  Future<void> getJournalEntries() async {
    entryList.clear();
    await FirebaseFirestore.instance.collection("JournalEntries").get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs)
          entryList.add(_createJournalEntry((docSnapshot.get('Date')), docSnapshot.get('Subject'), docSnapshot.get('Text')));
      },
      onError: (e) => print("Error completing: $e"),
    );
    setState(() {
    });
  }
}