

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:firstapp/Colors.dart';


import 'addDeadline.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'deadlineList.dart';

class Deadlines extends StatefulWidget {
  @override
  _DeadlinesState createState() => _DeadlinesState();
}

class _DeadlinesState extends State<Deadlines> {
  final Future<FirebaseApp> _fbApp = Firebase.initializeApp();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        backgroundColor: appColors.Orange,
        title: Text('Upcoming Deadlines',
          style: TextStyle(
              color: appColors.Cream
          ),
        ),
      ),
      body: Center(
          child: Column(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                child: Text("Deadlines",style: const TextStyle(fontWeight: FontWeight.bold, color: appColors.Orange), textScaleFactor: 4,)
                ,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.Orange
                ),
                child: Text('Add Deadlines',style: TextStyle(
                  color: appColors.Cream
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return AddDeadLines();
                  }));
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.Orange
                ),
                child: Text('See Deadlines',style: TextStyle(
                    color: appColors.Cream
                ),
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return DeadlinesList();
                  }));
                },
              )
            ],
          )
      ),
    );
  }
}

class AddDeadLines extends StatefulWidget {
  @override
  _AddDeadLinesState createState() => _AddDeadLinesState();
}

class _AddDeadLinesState extends State<AddDeadLines> {
  final databaseReference = FirebaseFirestore.instance.collection('deadlines');
  TextEditingController hourController = TextEditingController();
  TextEditingController minuteController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('add deadlines here: '),
      ),
      body: Center(
        child:Column(children: <Widget>[
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Time:(24-hour, minute) '
              ),
              Container(
                height: 40,
                width: 60,
                child: Center(
                  child:TextField(
                    controller: hourController,
                    keyboardType: TextInputType.datetime,
                  ),
                ),
              ),
              SizedBox(width: 20),
              Container(
                height: 40,
                width: 60,
                child: Center(
                  child: TextField(
                    controller: minuteController,
                    keyboardType: TextInputType.datetime,
                  ),
                )
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  'Date: (month, day, year) '
              ),
              Container(
                height: 40,
                width: 60,
                child: Center(
                  child:TextField(
                    controller: monthController,
                    keyboardType: TextInputType.datetime,
                  ),
                ),
              ),
              SizedBox(width: 20),
              Container(
                  height: 40,
                  width: 60,
                  child: Center(
                    child: TextField(
                      controller: dayController,
                      keyboardType: TextInputType.datetime,
                    ),
                  )
              ),
              SizedBox(width: 20),
              Container(
                  height: 40,
                  width: 60,
                  child: Center(
                    child: TextField(
                      controller: yearController,
                      keyboardType: TextInputType.datetime,
                    ),
                  )
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  'Deadline name: '
              ),
              Container(
                height: 40,
                width: 60,
                child: Center(
                  child:TextField(
                    controller: nameController,
                    keyboardType: TextInputType.name,
                  ),
                ),
              ),
              SizedBox(width: 20),

            ],
          ),
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  primary: Colors.green
              ),
              child: Text('add Deadlines'),
              onPressed: () {
                print(yearController.text);
                print(monthController.text);
                print(dayController.text);
                print(hourController.text);
                print(minuteController.text);
                DateTime deadline = DateTime(int.parse(yearController.text),int.parse(monthController.text.toString()), int.parse(dayController.text.toString()), int.parse(hourController.text.toString()), int.parse(minuteController.text.toString()));
              if (DateTime.now().isBefore(deadline)){
                //using the database's count, new entries will never write over other entries
                writeDeadline(deadline, nameController.text);
              }
              else{
                print('deadline must be in the future');
              }
                },
            ),
      ]
          )

        ],)
      )
    );
  }
  void writeDeadline(DateTime time, String name){
    final data = {"date" : time.toString(), "name": name};
    databaseReference.add(data);
  }

}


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



