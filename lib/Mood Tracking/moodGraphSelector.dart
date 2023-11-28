
import 'package:firstapp/Colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'moodData.dart';

import 'Graph.dart';


class moodGraphSelector extends StatefulWidget {
  @override
  _moodGraphSelectorState createState() => _moodGraphSelectorState();
}

class _moodGraphSelectorState extends State<moodGraphSelector> {
  moodData Moods = new moodData();
  final activityLabels = [
    'None',
    'Walk/Hike',
    'Run',
    'Swim',
    'Weights',
    'Sports'
  ];
  final moodLabels = [
    'Happy',
    'Sad',
    'Mad',
    'Goofy',
    'Exhausted',
    'Broken',
  ];
  @override
  void initState() {
    Moods.getData();
    super.initState();
  }


  double _kItemExtent = 32.0;
  List<String> graph = <String>[
    'No Activity',
    'Walking/Hiking',
    'Running',
    'Swimming',
    'Weight Lifting',
    'Sports',
    'Happy',
    'Sad',
    'Mad',
    'Goofy',
    'Exhausted',
    'Broken',
  ];
  int _selectedGraph = 0;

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
            title: Text('Mood Graphs: ',
            style: TextStyle(
              color: appColors.Cream
            ),
            ),
          ),
          body: DefaultTextStyle(
              style: TextStyle(
                color: appColors.Lavender,
                fontSize: 22.0,
              ),
              child: Center(
                  child: Column(
                      children: <Widget>[
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            const Text('Selected Graph: '),
                            CupertinoButton(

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
                                        initialItem: _selectedGraph,
                                      ),
                                      // This is called when selected item is changed.
                                      onSelectedItemChanged: (
                                          int selectedItem) {
                                        setState(() {
                                          _selectedGraph = selectedItem;
                                        });
                                      },
                                      children:
                                      List<Widget>.generate(
                                          graph.length, (int index) {
                                        return Center(
                                            child: Text(graph[index],
                                            style: TextStyle(
                                              color: appColors.Lavender
                                            ),));
                                      }),
                                    ),
                                  ),
                              // This displays the selected fruit name.
                              child: Text(
                                graph[_selectedGraph],
                                style: const TextStyle(
                                  fontSize: 22.0,
                                  color: appColors.Lavender
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: appColors.Lavender
                                ),
                                child: Text('show selected graph',
                                style: TextStyle(
                                  color: appColors.Cream
                                ),
                                ),
                                onPressed: () {
                                  switch (_selectedGraph) {
                                    case 0: //'No Activity',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.NAtotal, moodLabels, "Moods for: No Activity");
                                              }));
                                      break;
                                    case 1: //'Walking/Hiking',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.WHtotal, moodLabels, "Moods for: Walking/Hiking");
                                              }));
                                      break;
                                    case 2: //'Running',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Rtotal, moodLabels, "Moods for: Running");
                                              }));
                                      break;
                                    case 3: //'Swimming',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Swtotal, moodLabels, "Moods for: Swimming");
                                              }));
                                      break;
                                    case 4: //'Weight Lifting',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.WLtotal, moodLabels, "Moods for: Weight Lifting");
                                              }));
                                      break;
                                    case 5: //'Sports',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Sptotal, moodLabels, "Moods for: Sports");
                                              }));
                                      break;
                                    case 6: //'Happy',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Htotal, activityLabels, "Activities for: Happy");
                                              }));
                                      break;
                                    case 7: //'Sad',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Stotal, activityLabels, "Activities for: Sad");
                                              }));
                                      break;
                                    case 8: //'Mad',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Mtotal, activityLabels, "Activities for: Mad");
                                              }));
                                      break;
                                    case 9: //'Goofy',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Gtotal, activityLabels, "Activities for: Goofy");
                                              }));
                                      break;
                                    case 10: //'Exhausted',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Etotal, activityLabels, "Activities for: Exhausted");
                                              }));
                                      break;
                                    case 11: //'Broken',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Btotal, activityLabels, "Activities for: Broken");
                                              }));
                                      break;
                                  }
                                },
                              ),
                            ]
                        )

                      ]
                  )
              )
          )
      );
    }
  }
