
import 'dart:core';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class EActivityGraph extends StatefulWidget {

  List<double> total= [];
  EActivityGraph(List<double> totals){
    total = totals;
  }

  @override
  _EActivityGraphState createState() => _EActivityGraphState(total);

}

class _EActivityGraphState extends State<EActivityGraph> {
  _EActivityGraphState(List<double> totals){
    total = totals;
  }

  final double width = 15;
  List<double> total = [];
  List<BarChartGroupData> rawBarGroups = [];



  @override
  void initState() {
    super.initState();
    final barGroup1 = makeGroupData(0, total[0], Colors.redAccent);
    final barGroup2 = makeGroupData(1, total[1], Colors.orangeAccent);
    final barGroup3 = makeGroupData(2, total[2], Colors.yellow);
    final barGroup4 = makeGroupData(3, total[3], Colors.lightGreenAccent);
    final barGroup5 = makeGroupData(4, total[4], Colors.lightBlue);
    final barGroup6 = makeGroupData(5, total[5], Colors.purpleAccent);

    final items = [
      barGroup1,
      barGroup2,
      barGroup3,
      barGroup4,
      barGroup5,
      barGroup6,
    ];
    rawBarGroups = items;
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                makeTransactionsIcon(),
                const SizedBox(
                  width: 38,
                ),
                const Text(
                  'Transactions',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
                const SizedBox(
                  width: 4,
                ),
                const Text(
                  'state',
                  style: TextStyle(color: Color(0xff77839a), fontSize: 16),
                ),
              ],
            ),
            const SizedBox(
              height: 38,
            ),
            Expanded(
              child: BarChart(
                BarChartData(
                  maxY: 20,

                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: bottomTitles,
                        reservedSize: 42,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        interval: 1,
                        getTitlesWidget: leftTitles,
                      ),
                    ),
                  ),
                  borderData: FlBorderData(
                    show: false,
                  ),
                  barGroups: rawBarGroups,
                  gridData: const FlGridData(show: false),
                ),
              ),
            ),
            const SizedBox(
              height: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff7589a2),
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    String text;
    if (value == 0) {
      text = '1K';
    } else if (value == 10) {
      text = '5K';
    } else if (value == 19) {
      text = '10K';
    } else {
      return Container();
    }
    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 0,
      child: Text(text, style: style),
    );
  }

  Widget bottomTitles(double value, TitleMeta meta) {
    final titles = <String>['Mn', 'Te', 'Wd', 'Tu', 'Fr', 'St', 'Su'];

    final Widget text = Text(
      titles[value.toInt()],
      style: const TextStyle(
        color: Color(0xff7589a2),
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
    );

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 16, //margin top
      child: text,
    );
  }

  BarChartGroupData makeGroupData(int x, double y, Color color) {
    return BarChartGroupData(
      barsSpace: 20,
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: width,
        )
      ],
    );
  }

  Widget makeTransactionsIcon() {
    const width = 4.5;
    const space = 3.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: width,
          height: 10,
          color: Colors.white.withOpacity(0.4),
        ),
        const SizedBox(
          width: space,
        ),
        Container(
          width: width,
          height: 28,
          color: Colors.white.withOpacity(0.8),
        ),
        const SizedBox(
          width: space,
        ),
        Container(
          width: width,
          height: 42,
          color: Colors.white.withOpacity(1),
        ),
        const SizedBox(
          width: space,
        ),
        Container(
          width: width,
          height: 28,
          color: Colors.white.withOpacity(0.8),
        ),
        const SizedBox(
          width: space,
        ),
        Container(
          width: width,
          height: 10,
          color: Colors.white.withOpacity(0.4),
        ),
      ],
    );
  }
  Future<void> getTotals() async{
    total.clear();
    await FirebaseFirestore.instance.collection("moods").where("mood", isEqualTo: "Exhausted").get().then(
          (querySnapshot) {
        for (var docSnapshot in querySnapshot.docs) {
          if(docSnapshot.get("activity") == "No Activity"){
            total[0]++;
          }
          else if(docSnapshot.get("activity") == "Walking/Hiking"){
            total[1]++;
          }
          else if(docSnapshot.get("activity") == "Running"){
            total[2]++;
          }
          else if(docSnapshot.get("activity") == "Swimming"){
            total[3]++;
          }
          else if(docSnapshot.get("activity") == "Weight Lifting"){
            total[4]++;
          }
          else{
            total[5]++;
          }
        }
      },

      onError: (e) => print("Error completing: $e"),

    );

    setState(() {});
  }
  setBarData(){
    final barGroup1 = makeGroupData(0, total[0], Colors.redAccent);
    final barGroup2 = makeGroupData(1, total[1], Colors.orangeAccent);
    final barGroup3 = makeGroupData(2, total[2], Colors.yellow);
    final barGroup4 = makeGroupData(3, total[3], Colors.lightGreenAccent);
    final barGroup5 = makeGroupData(4, total[4], Colors.lightBlue);
    final barGroup6 = makeGroupData(5, total[5], Colors.purpleAccent);

    final items = [
      barGroup1,
      barGroup2,
      barGroup3,
      barGroup4,
      barGroup5,
      barGroup6,
    ];
    rawBarGroups = items;
  }
}
