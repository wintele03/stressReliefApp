import 'package:firstapp/Colors.dart';
import 'package:firstapp/Youtube%20Videos/videoData.dart';
import 'package:firstapp/Youtube%20Videos/youtubeAddVideos.dart';
import 'package:firstapp/Youtube%20Videos/youtubeFavoritesTab.dart';
import 'package:firstapp/Youtube%20Videos/youtubeVideoApp.dart';
import 'package:flutter/material.dart';

class YoutubeMenuScreen extends StatefulWidget {

  @override
  _YoutubeMenuScreen createState() => _YoutubeMenuScreen();

}

class _YoutubeMenuScreen extends State<YoutubeMenuScreen> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    tabController = TabController(
        length: 3,
        vsync: this
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_sharp, color: appColors.Cream),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text("Youtube Videos"),
        centerTitle: true,
        backgroundColor: appColors.darkRed,
      ),
      body: DefaultTabController(
        length: 3,
        child: Stack(
          children: <Widget>[
            Container(
              height: double.infinity,
              width: double.infinity,
            ),
            Scaffold(
              backgroundColor: appColors.darkCream,
              bottomNavigationBar: Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: TabBar(
                  controller: tabController,
                  tabs: <Widget>[
                    Tab(icon: Icon(Icons.video_library),),
                    Tab(icon: Icon(Icons.thumb_up_alt),),
                    Tab(icon: Icon(Icons.add),),
                  ],
                  labelColor: appColors.Red,
                  indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(color: appColors.Red, width: 4.0),
                    insets: EdgeInsets.only(bottom: 44),
                  ),
                  unselectedLabelColor: Colors.grey,
                ),
              ),
              body: TabBarView(
                controller: tabController,
                children: <Widget>[
                  YoutubeVideoApp(),
                  YoutubeFavoritesTab(),
                  YoutubeAddVideos(),
                ],
              )
            )
          ]
        ),
      )
    );
  }
}