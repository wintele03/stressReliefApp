import 'package:firstapp/Alarm%20System/alarmLogic.dart';
import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class RepeatAlarm extends StatefulWidget {
  @override
  _RepeatAlarm createState() => _RepeatAlarm();
}
List<bool> selectedDays = List.generate(7, (index) => false);
class _RepeatAlarm extends State<RepeatAlarm> {
  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;
  //List<bool> selectedDays = List.generate(7, (index) => false);

  @override
  void initState() {
    super.initState();
    flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('app_icon');

    final InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings,);
  }

  Future<void> onSelectNotification(String payload) async {
    print('Notification tapped with payload: $payload');
  }

  Future<void> _scheduleRepeatingAlarm() async {
    for (int i = 1; i <= 7; i++) {
      if (selectedDays[i - 1]) {
        await _scheduleNotification(i);
      }
    }
  }

  Future<void> _scheduleNotification(int day) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'alarm_channel_id',
      'Alarm Channel',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    final Time time = Time();

    final DateTime now = DateTime.now();
    final DateTime dateTime= DateTime(
      now.year,
      now.month,
      now.day + ((day - now.weekday + 7) % 7),
      time.hour,
      time.minute,
      time.second,
    );

    final scheduledDate = tz.TZDateTime.from(dateTime, tz.local);

    await flutterLocalNotificationsPlugin.zonedSchedule(
        day,
        'Alarm',
        'This is a repeating alarm for ${_getDayName(day)}',
        scheduledDate,
        platformChannelSpecifics,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        androidAllowWhileIdle: true,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: 'Custom_Sound',
    );
  }

  String _getDayName(int day) {
    switch (day) {
      case 1:
        return 'Monday';
      case 2:
        return 'Tuesday';
      case 3:
        return 'Wednesday';
      case 4:
        return 'Thursday';
      case 5:
        return 'Friday';
      case 6:
        return 'Saturday';
      case 7:
        return 'Sunday';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        backgroundColor: appColors.Blue,
        title: Text('Repeat Alarm for Weekdays', style: TextStyle(
            color: appColors.Cream
        ),),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Select Weekdays for Alarm:',
            style: const TextStyle(fontSize: 20,
              color: appColors.darkBlue
            ), //textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: List.generate(7, (index) {
              int day = index + 1;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDays[index] = !selectedDays[index];
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: selectedDays[index] ? appColors.darkBlue : appColors.Blue,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(
                    _getDayShortName(day),
                    style: TextStyle(
                      color: appColors.Cream,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: appColors.darkBlue
            ),
            child: Text('Save Repeat', style: TextStyle(
                color: appColors.Cream
            ),
            ),

            onPressed: (){
              _scheduleRepeatingAlarm();
              Navigator.pop(context);
              addRepeat();
            },
          ),
        ],
      ),
    );
  }

  void addRepeat(){
    databaseReference.add({
      'repeat': selectedDays.toString()
    });
  }
  String _getDayShortName(int day) {
    switch (day) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      default:
        return '';
    }
  }
}
