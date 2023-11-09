import 'package:cloud_firestore/cloud_firestore.dart';

class Alarm {
  int hour;
  int minutes;

  Alarm(this.hour, this.minutes,);
}

List<String> alarms = [];
CollectionReference databaseReference = FirebaseFirestore.instance.collection('Alarms');

void addAlarm(int hour, int minutes) {
  databaseReference.add({
    'hour': hour.toString(),
    'minute': minutes.toString(),
  });
}