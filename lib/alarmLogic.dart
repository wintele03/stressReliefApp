class Alarm {
  int hour;
  int minutes;

  Alarm(this.hour, this.minutes,);
}

List<Alarm> alarms = [];

void addAlarm(int hour, int minutes) {
  final newAlarm = Alarm(hour, minutes);
  alarms.add(newAlarm);
}