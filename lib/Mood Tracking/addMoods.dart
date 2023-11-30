import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class AddMoods extends StatefulWidget {
  @override
  _AddMoodsState createState() => _AddMoodsState();
}

class _AddMoodsState extends State<AddMoods> {
  final databaseReference = FirebaseFirestore.instance.collection('moods');
  TextEditingController descriptionController = TextEditingController();
  double _kItemExtent = 32.0;
  List<String> activities = <String>[
    'No Activity',
    'Walking/Hiking',
    'Running',
    'Swimming',
    'Weight Lifting',
    'Sports',
  ];
  double _jItemExtent = 32.0;
  List<String> moods = <String>[
    'Happy',
    'Sad',
    'Mad',
    'Goofy',
    'Exhausted',
    'Broken',
  ];


  int _selectedMood = 0;
  int _selectedActivity = 0;

  // This shows a CupertinoModalPopup with a reasonable fixed height which hosts CupertinoPicker.
  void _showDialog(Widget child) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) =>
          Container(
            height: 216,
            padding: const EdgeInsets.only(top: 6.0),
            // The Bottom margin is provided to align the popup above the system navigation bar.
            margin: EdgeInsets.only(
              bottom: MediaQuery
                  .of(context)
                  .viewInsets
                  .bottom,
            ),
            // Provide a background color for the popup.
            color: appColors.Cream,
            // Use a SafeArea widget to avoid system overlaps.
            child: SafeArea(
              top: false,
              child: child,
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        backgroundColor: appColors.Lavender,
        title: Text('Log Moods: ', style: TextStyle(
        color: appColors.Cream
        ),
        ),
      ),
      body: DefaultTextStyle(
        style: TextStyle(
          color: appColors.deepBlue,
          fontSize: 22.0,
        ),
        child: Center(
    child: Column(
    children: <Widget>[
      SizedBox(height: 30),
           Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('Selected Activity: ',
              style: TextStyle(
                color: appColors.Lavender
              ),
              ),
              CupertinoButton(
                color: appColors.Cream,
                padding: EdgeInsets.zero,
                // Display a CupertinoPicker with list of fruits.
                onPressed: () =>
                    _showDialog(
                      CupertinoPicker(
                        backgroundColor: appColors.Cream,

                        magnification: 1.22,
                        squeeze: 1.2,
                        useMagnifier: true,
                        itemExtent: _kItemExtent,
                        // This sets the initial item.
                        scrollController: FixedExtentScrollController(
                          initialItem: _selectedActivity,
                        ),
                        // This is called when selected item is changed.
                        onSelectedItemChanged: (int selectedItem) {
                          setState(() {
                            _selectedActivity = selectedItem;
                          });
                        },
                        children:
                        List<Widget>.generate(activities.length, (int index) {
                          return Center(child: Text(activities[index],
                          style: TextStyle(
                            color: appColors.Lavender
                          ),
                          ));
                        }),
                      ),
                    ),
                // This displays the selected fruit name.
                child: Text(
                  activities[_selectedActivity],
                  style: const TextStyle(
                    fontSize: 22.0,
                    color: appColors.Lavender,
                  ),
                ),
              ),
            ],
          ),
      SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('Selected Mood: ',
              style: TextStyle(
                color: appColors.Lavender
              ),
              ),
              CupertinoButton(
                color: appColors.Cream,
                padding: EdgeInsets.zero,
                // Display a CupertinoPicker with list of fruits.
                onPressed: () =>
                    _showDialog(
                      CupertinoPicker(
                        backgroundColor: appColors.Cream,
                        magnification: 1.22,
                        squeeze: 1.2,
                        useMagnifier: true,
                        itemExtent: _kItemExtent,
                        // This sets the initial item.
                        scrollController: FixedExtentScrollController(
                          initialItem: _selectedMood,
                        ),
                        // This is called when selected item is changed.
                        onSelectedItemChanged: (int selectedItem) {
                          setState(() {
                            _selectedMood = selectedItem;
                          });
                        },
                        children:
                        List<Widget>.generate(moods.length, (int index) {
                          return Center(child: Text(moods[index],
                          style: TextStyle(
                            color: appColors.Lavender
                          ),
                          ));
                        }),
                      ),
                    ),
                // This displays the selected fruit name.
                child: Text(
                  moods[_selectedMood],
                  style: const TextStyle(
                    fontSize: 22.0,
                    color: appColors.Lavender
                  ),
                ),
              ),
            ],
          ),
      SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
              'Description: ',
            style: TextStyle(color: appColors.Lavender),

          ),
          ]
      ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
          Container(
            height: 40,
            width: 200,
            child: Center(
              child:TextField(
                controller: descriptionController,
                keyboardType: TextInputType.multiline,
                cursorColor: appColors.Lavender,
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: appColors.Lavender
                    )
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: appColors.Lavender
                    )
                  )
                ),
                style: TextStyle(
                  color: appColors.Lavender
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
                    backgroundColor: appColors.Lavender,
                ),
                child: Text('Add Mood Log',
                  style: TextStyle(
                    color: appColors.Cream
                  ),
                ),
                onPressed: () {

                addMood(moods[_selectedMood], activities[_selectedActivity], descriptionController.text);
                },
              ),
          ],
        ),
      ]
        ),
      ),
    )
    );
  }
  void addMood(String mood, String activity, String description){
    final data = {"date" : DateTime.timestamp().toString().substring(0,16), "mood": mood, "activity": activity, "description": description};
    databaseReference.add(data);
  }
}