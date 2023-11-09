import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Alarm%20System/alarmLogic.dart';
import 'package:flutter/material.dart';

class DisplayAlarms extends StatefulWidget {
  @override
  _DisplayAlarms createState() => _DisplayAlarms();
}


class _DisplayAlarms extends State<DisplayAlarms> {
  @override
  void initState() {
    super.initState();
    getAlarms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('All Available Alarms: '),
        ),
        body:
        ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: alarms.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(

                          trailing: Icon(Icons.delete),
                          title: Text(alarms[index]),

                        )
                      ]
                  )
              );
            }
        )

    );
  }

  Future<void> getAlarms() async {
    alarms.clear();
    await FirebaseFirestore.instance.collection("Alarms").get().then(
          (querySnapshot) {
        print("Successfully completed");
        for (var docSnapshot in querySnapshot.docs) {
          print('${docSnapshot.id} => ${docSnapshot.data()}');
          alarms.add({docSnapshot.data()}.toString());

        }
      },

      onError: (e) => print("Error completing: $e"),

    );
    setState(() {

    });
  }
}