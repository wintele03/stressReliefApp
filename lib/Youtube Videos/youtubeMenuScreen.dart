import 'package:firstapp/Youtube%20Videos/youtubeFavoritesTab.dart';
import 'package:firstapp/Youtube%20Videos/youtubeVideoApp.dart';
import 'package:flutter/material.dart';

class YoutubeMenuScreen extends StatefulWidget {

  @override
  _YoutubeMenuScreen createState() => _YoutubeMenuScreen();

}

class _YoutubeMenuScreen extends State<YoutubeMenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 3,
        child: Stack(
          children: <Widget>[
            Container(
              height: double.infinity,
              width: double.infinity,
            ),
            Scaffold(
              bottomNavigationBar: Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: TabBar(
                  tabs: <Widget>[
                    Tab(icon: Icon(Icons.video_library),),
                    Tab(icon: Icon(Icons.favorite),),
                    Tab(icon: Icon(Icons.add),),
                  ],
                  labelColor: Colors.deepPurple,
                  indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(color: Colors.deepPurple, width: 4.0),
                    insets: EdgeInsets.only(bottom: 44),
                  ),
                  unselectedLabelColor: Colors.grey,
                ),
              ),
              body: TabBarView(
                children: <Widget>[
                  YoutubeVideoApp(),
                  YoutubeFavoritesTab(),

                ],
              )
            )
          ]
        ),
      )
    );
  }
}