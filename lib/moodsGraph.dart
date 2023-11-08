
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';


class MoodsGraph extends StatefulWidget {
  @override
  _MoodsGraphState createState() => _MoodsGraphState();

}

class _MoodsGraphState extends State<MoodsGraph> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('upcoming deadlines: '),
      ),
    );
  }
}