
//import 'dart:html';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';


class DeadlinesList extends StatefulWidget {
  @override
  _DeadlinesListState createState() => _DeadlinesListState();

}

class _DeadlinesListState extends State<DeadlinesList> {
  final databaseReference = FirebaseFirestore.instance.collection('deadlines');
  List<Deadline> deadlineList = [];
  @override
  void initState() {
    getDeadlines();
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
      backgroundColor: appColors.darkCream,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('upcoming deadlines: '),
        ),
        body:
        ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: deadlineList.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(

                          tileColor: appColors.Cream,
                          title: Text(deadlineList[index].name, style: TextStyle(
                            color: appColors.darkOrange
                          ),),
                          subtitle: Text(deadlineList[index].date, style: TextStyle(
                              color: appColors.darkOrange
                          ),),
                        trailing: Icon(
                        Icons.delete,
                        color: appColors.Orange,
                        ),
                            onTap:  () async{
                            setState(() {
                            databaseReference.doc(deadlineList[index].documentID).delete().then((_) {
                              print('Video successfully deleted!');
                            }).catchError((error) {
                              print('Error Deleting document: $error');
                            });

                            });
                            await getDeadlines();
                            }





                          ),
                      ]
                  )
              );
            }
        )

    );

  }


  Future<void> getDeadlines() async {
    deadlineList.clear();
    await FirebaseFirestore.instance.collection("deadlines").get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          deadlineList.add(Deadline(docSnapshot.get('name').toString(), docSnapshot.get('date').toString(), docSnapshot.id.toString()));

        }
      },

      onError: (e) => print("Error completing: $e"),

    );
    setState(() {

    });
  }

}
class Deadline{
  String name;
  String date;
  String documentID;

  Deadline(this.name,this.date, this.documentID);
}
