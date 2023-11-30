import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';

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
      backgroundColor: appColors.Cream,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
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
                          backgroundColor: appColors.Orange
                      ),
                      child: Text('add Deadlines'),
                      onPressed: () {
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
