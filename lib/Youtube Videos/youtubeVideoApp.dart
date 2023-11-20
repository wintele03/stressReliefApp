import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';


class YoutubeVideoApp extends StatefulWidget {
  @override
  _YoutubeVideoApp createState() => _YoutubeVideoApp();
}

class _YoutubeVideoApp extends State<YoutubeVideoApp> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: null,
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('Videos').snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return ListView(
            children: snapshot.data!.docs.map((document) {
              var url = document['url'];

              YoutubePlayerController _controller = YoutubePlayerController(
                initialVideoId: YoutubePlayer.convertUrlToId(url).toString(),
                flags: YoutubePlayerFlags(
                  autoPlay: false,
                  mute: false,
                  disableDragSeek: false,
                  loop: false,
                  isLive: false,
                  forceHD: false,
                ),
              );

              return Center(
                child: Container(
                  width: MediaQuery.of(context).size.width / 1.2,
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(top: 20, bottom: 5,),
                        child: Text(document['title'],
                            style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.black,
                            )
                        ),
                      ),
                      YoutubePlayer(
                        controller: _controller,
                        liveUIColor: Colors.amber,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        }),
    );
  }
}
