import 'package:weekday_selector/weekday_selector.dart';
import 'package:flutter/material.dart';


printIntAsDay(int day){
  print('Received integer: $day. Corresponds to day: ${intDayToEnglish(day)}');
}

String intDayToEnglish(int day) {
  if(day % 7 == DateTime.sunday % 7) return 'Sunday';
  if(day % 7 == DateTime.monday % 7) return 'Monday';
  if(day % 7 == DateTime.tuesday % 7) return 'Tuesday';
  if(day % 7 == DateTime.wednesday % 7) return 'Wednesday';
  if(day % 7 == DateTime.thursday % 7) return 'Thursday';
  if(day % 7 == DateTime.friday % 7) return 'Friday';
  if(day % 7 == DateTime.saturday % 7) return 'Saturday';
  throw 'This should not happen: $day';
}
class DisplayedDays extends StatefulWidget{
  @override
  _DisplayedDaysState createState() =>
      _DisplayedDaysState();
}

class _DisplayedDaysState extends State<DisplayedDays> {
  final values = List.filled(7, false);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        WeekdaySelector(
          displayedDays: {
            DateTime.sunday,
            DateTime.monday,
            DateTime.tuesday,
            DateTime.wednesday,
            DateTime.thursday,
            DateTime.friday,
            DateTime.saturday,
          },
          onChanged: (v) {
            printIntAsDay (v);
            setState(() {
              values[v % 7] = !values[v % 7];
            });
          },
          values: values,
        ),
      ],
    );
  }
}
class SelectedDays extends StatefulWidget {
  @override
  _SelectedDaysState createState() =>
      _SelectedDaysState();
}

class _SelectedDaysState extends State<SelectedDays> {
  final values = List.filled(7, false);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        WeekdaySelector(
          selectedFillColor: Colors.blue,
          onChanged: (v) {
            printIntAsDay(v);
            setState(() {
              values[v % 7] = !values[v % 7];
            });
          },
          values: values,
        ),
      ],
    );
  }
}