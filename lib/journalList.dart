import 'package:firstapp/Journal%20Entries/journalEntry.dart';
import 'package:firstapp/Journal%20Entries/subjectLine.dart';
import 'package:firstapp/Colors.dart';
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
        backgroundColor: appColors.darkMode,
        appBar: AppBar(
          title: Text('Your past Journal Entries: ', style: TextStyle(color: Colors.grey)),
          backgroundColor: appColors.Teal,
          centerTitle: true,
        ),
        body: ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: entryList.length,
            itemBuilder: (BuildContext context, int i) {
              return Card(
                  color: Color.fromRGBO(50, 50, 80, 1.0),
                  child: Column(
                      children: <Widget>[
                        ListTile(
                          title: Text(entryList[i].getEntrySubject().getSubject(), style: TextStyle(color: Colors.white)),
                        ),
                        Row(
                          children: <TextButton>[
                            TextButton(
                                child: const Text('View'),
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return DisplayJournal(entryList[i]);
                                      })
                                  );
                                }
                            ),

                            TextButton(
                                child: const Text('Delete'),
                                onPressed: () {
                                  FirebaseFirestore.instance.collection("JournalEntries").doc(entryList[i].getDocumentID()).delete();
                                  getJournalEntries();
                                }
                            ),
                          ],
                        ),

                      ]
                  )
              );
            }
        )

    );

  }

  JournalEntry _createJournalEntry(String date, String subject, String text, String docID) {
    JournalEntry _j = new JournalEntry(DateTime.parse(date), Subject(subject), text, docID);
    return _j;
  }


  Future<void> getJournalEntries() async {
    entryList.clear();
    await FirebaseFirestore.instance.collection("JournalEntries").get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs)
          entryList.add(_createJournalEntry((docSnapshot.get('Date')), docSnapshot.get('Subject'), docSnapshot.get('Text'), docSnapshot.id.toString()));
      },
      onError: (e) => print("Error completing: $e"),
    );
    setState(() {
    });
  }
}