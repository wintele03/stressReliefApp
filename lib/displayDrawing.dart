import 'package:flutter/material.dart';
import 'package:scribble/scribble.dart';
import 'package:firstapp/Colors.dart';

class DisplayDrawing extends StatefulWidget {

  const DisplayDrawing(this.drawingSketch, this.drawingTitle);
  final Sketch drawingSketch;
  final String drawingTitle;

  @override
  _DisplayDrawingState createState() => _DisplayDrawingState();
}

class _DisplayDrawingState extends State<DisplayDrawing> {

  ScribbleNotifier noti = new ScribbleNotifier();


  @override
  Widget build(BuildContext context) {
    Sketch s = widget.drawingSketch;
    noti.setSketch(sketch: s);

    _displayImage(context);

    return Scaffold(
        backgroundColor: appColors.darkMode,
        appBar: AppBar(
          title: Text('Drawing', style: TextStyle(color: Colors.grey)),
          backgroundColor: appColors.Teal,
          centerTitle: true,
        ),
        body: Center(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 2,
            child: Stack(
              children: [
                Scribble(
                  notifier: noti,
                  drawPen: false,
                ),
              ],
            ),
          ),
        )
    );
  }

  Future<void> _displayImage(BuildContext context) async {
    final img = await noti.renderImage();
    showDialog (
        context: context,
        builder: (context) => AlertDialog(
          title: Text(widget.drawingTitle),
          content: Image.memory(img.buffer.asUint8List()),
        )
    );
  }
}