import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';

class AddDeadLines extends StatefulWidget {
  @override
  _AddDeadLinesState createState() => _AddDeadLinesState();
}

class _AddDeadLinesState extends State<AddDeadLines> {
  String? _errorText;
  String? _errorText1;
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
          title: Text('Add Deadlines Here: ', style: TextStyle(
              color: appColors.Cream
          ),
          ),
        ),
        body: Center(
            child:Column(children: <Widget>[
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'Time:(24-Hour, Minute) ', style: TextStyle(
                      color: appColors.darkOrange
                  ),
                  ),
                  Container(
                    height: 40,
                    width: 60,
                    child: Center(
                      child:TextField(
                        controller: hourController,
                        keyboardType: TextInputType.datetime,
                        cursorColor: appColors.darkOrange,
                        decoration: InputDecoration(
                          errorText: _errorText,
                            enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.Orange
                                )
                            ),
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.Orange
                                )
                            ),
                          errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: appColors.errorRed
                              )
                          ),
                            focusedErrorBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color: appColors.errorRed
                            )
                        )
                        ),
                        style: TextStyle(
                          color: appColors.darkOrange
                        ),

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
                          cursorColor: appColors.darkOrange,
                          decoration: InputDecoration(
                              errorText: _errorText,
                              enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.Orange
                                  )
                              ),
                              focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.Orange
                                  )
                              ),
                              errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.errorRed
                                  )
                              ),
                              focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.errorRed
                                  )
                              )
                          ),
                          style: TextStyle(
                              color: appColors.darkOrange
                          ),
                        ),
                      )
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'Date: (Month, Day, Year) ',
                    style: TextStyle(
                      color: appColors.darkOrange
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 60,
                    child: Center(
                      child:TextField(
                        controller: monthController,
                        keyboardType: TextInputType.datetime,
                        cursorColor: appColors.darkOrange,
                        decoration: InputDecoration(
                            errorText: _errorText,
                            enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.Orange
                                )
                            ),
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.Orange
                                )
                            ),
                            errorBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.errorRed
                                )
                            ),
                            focusedErrorBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.errorRed
                                )
                            )
                        ),
                        style: TextStyle(
                            color: appColors.darkOrange
                        ),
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
                          cursorColor: appColors.darkOrange,
                          decoration: InputDecoration(
                              errorText: _errorText,
                              enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.Orange
                                  )
                              ),
                              focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.Orange
                                  )
                              ),
                              errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.errorRed
                                  )
                              ),
                              focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.errorRed
                                  )
                              )
                          ),
                          style: TextStyle(
                              color: appColors.darkOrange
                          ),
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
                          cursorColor: appColors.darkOrange,
                          decoration: InputDecoration(
                              errorText: _errorText,
                              enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.Orange
                                  )
                              ),
                              focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.Orange
                                  )
                              ),
                              errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.errorRed
                                  )
                              ),
                              focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: appColors.errorRed
                                  )
                              )
                          ),
                          style: TextStyle(
                              color: appColors.darkOrange
                          ),
                        ),
                      )
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'Deadline Name: ',
                    style: TextStyle(
                      color: appColors.darkOrange
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 250,
                    child: Center(
                      child:TextField(
                        controller: nameController,
                        keyboardType: TextInputType.name,
                        cursorColor: appColors.darkOrange,
                        decoration: InputDecoration(
                          errorText: _errorText1,
                            enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.Orange
                                )
                            ),
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColors.Orange
                                )
                            ),
                          errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: appColors.errorRed
                              )
                          ),
                          focusedErrorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: appColors.errorRed
                              )
                        )
                        ),
                        style: TextStyle(
                            color: appColors.darkOrange
                        ),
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
                      child: Text('Add Deadlines',
                      style: TextStyle(
                        color: appColors.Cream
                      ),
                      ),
                      onPressed: () {
                        DateTime deadline = DateTime(int.parse(yearController.text),int.parse(monthController.text.toString()), int.parse(dayController.text.toString()), int.parse(hourController.text.toString()), int.parse(minuteController.text.toString()));
                        if (DateTime.now().isBefore(deadline)){
                          //using the database's count, new entries will never write over other entries
                          writeDeadline(deadline, nameController.text);
                          Navigator.of(context).pop();

                        }
                        else{
                          print('deadline must be in the future');
                          setState(() {
                            _errorText = ' ';
                            _errorText1 = '         Deadline Must Be In The Future';

                          });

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
