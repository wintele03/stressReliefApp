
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
    'All: Moods',
    'All: Activities',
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
                                child: Text('Show Selected Graph',
                                style: TextStyle(
                                  color: appColors.Cream
                                ),
                                ),
                                onPressed: () {
                                  switch (_selectedGraph) {
                                    case 0: //'All Moods',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.MoodTotal, moodLabels, "Distribution Of All Moods");
                                              }));
                                      break;
                                    case 1: //'All Activities',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.ActTotal, activityLabels, "Distribution Of All Activities");
                                              }));
                                      break;
                                    case 2: //'No Activity',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.NAtotal, moodLabels, "Moods For: No Activity");
                                              }));
                                      break;
                                    case 3: //'Walking/Hiking',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.WHtotal, moodLabels, "Moods For: Walking/Hiking");
                                              }));
                                      break;
                                    case 4: //'Running',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Rtotal, moodLabels, "Moods For: Running");
                                              }));
                                      break;
                                    case 5: //'Swimming',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Swtotal, moodLabels, "Moods For: Swimming");
                                              }));
                                      break;
                                    case 6: //'Weight Lifting',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.WLtotal, moodLabels, "Moods For: Weight Lifting");
                                              }));
                                      break;
                                    case 7: //'Sports',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Sptotal, moodLabels, "Moods For: Sports");
                                              }));
                                      break;
                                    case 8: //'Happy',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Htotal, activityLabels, "Activities For: Happy");
                                              }));
                                      break;
                                    case 9: //'Sad',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Stotal, activityLabels, "Activities For: Sad");
                                              }));
                                      break;
                                    case 10: //'Mad',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Mtotal, activityLabels, "Activities For: Mad");
                                              }));
                                      break;
                                    case 11: //'Goofy',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Gtotal, activityLabels, "Activities For: Goofy");
                                              }));
                                      break;
                                    case 12: //'Exhausted',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Etotal, activityLabels, "Activities For: Exhausted");
                                              }));
                                      break;
                                    case 13: //'Broken',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return Graph(Moods.Btotal, activityLabels, "Activities For: Broken");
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
