
import 'package:cloud_firestore/cloud_firestore.dart';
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
        appBar: AppBar(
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

                          title: Text(deadlineList[index].name),
                          subtitle: Text(deadlineList[index].date),

                        )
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
          deadlineList.add(Deadline(docSnapshot.get('name').toString(), docSnapshot.get('date').toString()));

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

  Deadline(this.name,this.date);
}
