
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';

import 'MoodLog.dart';

class MoodsList extends StatefulWidget {
  @override
  _MoodsListState createState() => _MoodsListState();

}

class _MoodsListState extends State<MoodsList> {
  final databaseReference = FirebaseFirestore.instance.collection('moods');
  List<moodLog> moodList = [];
  @override
  void initState() {
    getMoodLogs();
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
      backgroundColor: appColors.darkCream,
        appBar: AppBar(
          backgroundColor: appColors.Lavender,
          title: Text('Previous Mood Logs: ',
          style: TextStyle(
            color: appColors.Cream
          ),
          ),
        ),
        body:
        ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: moodList.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(
                          tileColor: appColors.Cream,
                          title: Text(moodList[index].mood + "\n" + "\n" +moodList[index].date +"\n",
                          style: TextStyle(
                            color: appColors.Lavender
                          ),
                          ),
                          subtitle: Text(moodList[index].activity + "\n" + "\n" +moodList[index].description,
                          style: TextStyle(
                            color: appColors.Lavender
                          ),
                          ),
                        )
                      ]
                  )
              );
            }
        )

    );

  }
//4894608

  Future<void> getMoodLogs() async {
    moodList.clear();
    await FirebaseFirestore.instance.collection("moods").orderBy('date', descending: true).get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          moodList.add(moodLog(docSnapshot.get('description').toString(), docSnapshot.get('date', ).toString(), docSnapshot.get('mood').toString(), docSnapshot.get('activity').toString()));

        }
      },

      onError: (e) => print("Error completing: $e"),

    );
    setState(() {

    });
  }

}

