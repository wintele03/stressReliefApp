
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'moodData.dart';
import 'activitiesGraphs/BActivityGraph.dart';
import 'activitiesGraphs/EActivityGraph.dart';
import 'activitiesGraphs/GActivityGraph.dart';
import 'activitiesGraphs/HActivityGraph.dart';
import 'activitiesGraphs/MActivityGraph.dart';
import 'activitiesGraphs/SActivityGraph.dart';
import 'moodsGraphs/NAMoodsGraph.dart';
import 'moodsGraphs/RMoodsGraph.dart';
import 'moodsGraphs/SpMoodsGraph.dart';
import 'moodsGraphs/SwMoodsGraph.dart';
import 'moodsGraphs/WHMoodsGraph.dart';
import 'moodsGraphs/WLMoodsGraph.dart';

class moodGraphSelector extends StatefulWidget {
  @override
  _moodGraphSelectorState createState() => _moodGraphSelectorState();
}

class _moodGraphSelectorState extends State<moodGraphSelector> {
  moodData Moods = new moodData();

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
              color: CupertinoColors.systemBackground.resolveFrom(context),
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
          appBar: AppBar(
            title: Text('log moods: '),
          ),
          body: DefaultTextStyle(
              style: TextStyle(
                color: CupertinoColors.label.resolveFrom(context),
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
                                            child: Text(graph[index]));
                                      }),
                                    ),
                                  ),
                              // This displays the selected fruit name.
                              child: Text(
                                graph[_selectedGraph],
                                style: const TextStyle(
                                  fontSize: 22.0,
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
                                    primary: Colors.green
                                ),
                                child: Text('show selected graph'),
                                onPressed: () {
                                  switch (_selectedGraph) {
                                    case 0: //'No Activity',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return NAMoodsGraph(Moods.NAtotal);
                                              }));
                                      break;
                                    case 1: //'Walking/Hiking',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return WHMoodsGraph(Moods.WHtotal);
                                              }));
                                      break;
                                    case 2: //'Running',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return RMoodsGraph(Moods.Rtotal);
                                              }));
                                      break;
                                    case 3: //'Swimming',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return SwMoodsGraph(Moods.Swtotal);
                                              }));
                                      break;
                                    case 4: //'Weight Lifting',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return WLMoodsGraph(Moods.WLtotal);
                                              }));
                                      break;
                                    case 5: //'Sports',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return SpMoodsGraph(Moods.Sptotal);
                                              }));
                                      break;
                                    case 6: //'Happy',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return HActivityGraph(Moods.Htotal);
                                              }));
                                      break;
                                    case 7: //'Sad',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return SActivityGraph(Moods.Stotal);
                                              }));
                                      break;
                                    case 8: //'Mad',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return MActivityGraph(Moods.Mtotal);
                                              }));
                                      break;
                                    case 9: //'Goofy',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return GActivityGraph(Moods.Gtotal);
                                              }));
                                      break;
                                    case 10: //'Exhausted',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return EActivityGraph(Moods.Etotal);
                                              }));
                                      break;
                                    case 11: //'Broken',
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return BActivityGraph(Moods.Btotal);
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
