import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DrawingList extends StatefulWidget {
  @override
  _DrawingListState createState() => _DrawingListState();

}

class _DrawingListState extends State<DrawingList> {
  final databaseReference = FirebaseFirestore.instance.collection('Drawings');

  List<String> entryList = [];
  List<String> entryIDs = [];

  @override
  void initState() {
    super.initState();
    getJournalEntries();
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
        appBar: AppBar(
          title: Text('Your past Drawings: '),
        ),
        body: ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: entryList.length,
            itemBuilder: (BuildContext context, int i) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(
                          title: Text(entryList[i]),
                        ),
                        Row(
                          children: <TextButton>[
                            TextButton(
                                child: const Text('View'),
                                onPressed: () {/*
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return DisplayDrawing(entryList[i]);
                                      })
                                  );
                                  */
                                }
                            ),

                            TextButton(
                                child: const Text('Delete'),
                                onPressed: () {
                                  FirebaseFirestore.instance.collection("Drawings").doc(entryIDs[i]).delete();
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


  Future<void> getJournalEntries() async {
    entryList.clear();
    await FirebaseFirestore.instance.collection("Drawings").get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          entryList.add(docSnapshot.get('title').toString());
          entryIDs.add(docSnapshot.id.toString());
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    setState(() {
    });
  }


}