import 'package:firstapp/Colors.dart';
import 'package:flutter/material.dart';
import 'videoData.dart';

class YoutubeAddVideos extends StatefulWidget {
  @override
  _YoutubeAddVideos createState() => _YoutubeAddVideos();

}

class _YoutubeAddVideos extends State<YoutubeAddVideos> {

  TextEditingController urlController = TextEditingController();
  TextEditingController titleController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Title of Video',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                )
              ),
              keyboardType: TextInputType.text,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            TextField(
              controller: urlController,
              decoration: InputDecoration(
                labelText: 'Video URL',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
              ),
              keyboardType: TextInputType.text,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            ElevatedButton(
                onPressed: () async {
                  final newVideo = {
                    "url" : urlController.text,
                    "title" : titleController.text,
                    "isFavorite" : false,
                  };
                  await databaseReference.add(newVideo);
                  tabController.animateTo(0);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.darkRed
                ),
                child: Text('Add Video'),
            ),
          ],
        ),
      ),
    );
  }

}