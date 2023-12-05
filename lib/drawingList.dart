import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/displayDrawing.dart';
import 'package:flutter/material.dart';
import 'package:scribble/scribble.dart';

class DrawingList extends StatefulWidget {
  @override
  _DrawingListState createState() => _DrawingListState();

}

class _DrawingListState extends State<DrawingList> {
  final databaseReference = FirebaseFirestore.instance.collection('Drawings');

  List<String> entryList = [];
  List<String> titleList = [];
  List<String> entryIDs = [];

  @override
  void initState() {
    super.initState();
    getDrawings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Your past Drawings: '),
        ),
        body: ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: titleList.length,
            itemBuilder: (BuildContext context, int i) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(
                          title: Text(titleList[i]),
                        ),
                        Row(
                          children: <TextButton>[
                            TextButton(
                                child: const Text('View'),
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return DisplayDrawing(_getSketch(entryList[i]), titleList[i]);
                                      })
                                  );
                                }
                            ),

                            TextButton(
                                child: const Text('Delete'),
                                onPressed: () {
                                  FirebaseFirestore.instance.collection(
                                      "Drawings").doc(entryIDs[i]).delete();
                                  getDrawings();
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


  Future<void> getDrawings() async {
    entryList.clear();
    await FirebaseFirestore.instance.collection("Drawings").get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          entryList.add(docSnapshot.get('text').toString());
          titleList.add(docSnapshot.get('title').toString());
          entryIDs.add(docSnapshot.id.toString());
        }
      },
      onError: (e) => print("Error completing: $e"),
    );
    setState(() {});
  }

  Sketch _getSketch(String drawing) {
    Map<String, dynamic> drawingMap = json.decode(drawing) as Map<String, dynamic>;

    Sketch scribbleSketch = Sketch.fromJson(drawingMap);

    return scribbleSketch;
  }
}