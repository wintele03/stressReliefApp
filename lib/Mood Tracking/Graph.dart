
import 'dart:core';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../Colors.dart';

class Graph extends StatefulWidget {

  List<double> total= [];
  List<String> labels = [];
  String title = '';
  Graph(List<double> totals, List<String> label, String titles){
    total = totals;
    labels = label;
    title = titles;
  }

  @override
  _GraphState createState() => _GraphState(total, labels, title);

}

class _GraphState extends State<Graph> {
  _GraphState(List<double> totals, List<String> labels, String titles){
    total = totals;
    label = labels;
    title = titles;
  }
  String title = '';
  double max = 0;
  final double width = 15;
  List<double> total = [];
  List<String> label = [];
  List<BarChartGroupData> rawBarGroups = [];



  @override
  void initState() {
    super.initState();
    final barGroup1 = makeGroupData(0, total[0], appColors.Lavender);
    final barGroup2 = makeGroupData(1, total[1], appColors.lightLavender);
    final barGroup3 = makeGroupData(2, total[2], appColors.Lavender);
    final barGroup4 = makeGroupData(3, total[3], appColors.lightLavender);
    final barGroup5 = makeGroupData(4, total[4], appColors.Lavender);
    final barGroup6 = makeGroupData(5, total[5], appColors.lightLavender);

    final items = [
      barGroup1,
      barGroup2,
      barGroup3,
      barGroup4,
      barGroup5,
      barGroup6,
    ];
    rawBarGroups = items;
    max = getMaxY();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      appBar: AppBar(
        title: Text(title, selectionColor: appColors.Cream),
        backgroundColor: appColors.Lavender,
      ),
      body: Column(
        children: <Widget>[

          Expanded(
            child: BarChart(
              BarChartData(
                maxY: max,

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
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: appColors.Lavender,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    String text;
    if (value == 0) {
      text = '0';
    } else if (value == (max / 4).round()) {
      text = (max / 4).round().toString();
    } else if (value == (max / 2).round()) {
      text = (max / 2).round().toString();
    } else if (value == (3 * max / 4).round()) {
      text = (3 * max / 4).round().toString();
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
    final titles = label;
    final Widget text = Text(
      titles[value.toInt()],
      style: const TextStyle(
        color: appColors.Lavender,
        fontWeight: FontWeight.bold,
        fontSize: 12,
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

  double getMaxY()
  {
    double max = 0;
    for(int i = 0; i < total.length; i++){
      if(total[i] > max){
        max = total[i];
      }
    }
    return max + .94;
  }
}