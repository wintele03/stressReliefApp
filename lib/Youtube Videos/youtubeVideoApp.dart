import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firstapp/Colors.dart';
import 'package:firstapp/Youtube%20Videos/videoData.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideoApp extends StatefulWidget {
  @override
  _YoutubeVideoApp createState() => _YoutubeVideoApp();
}

class _YoutubeVideoApp extends State<YoutubeVideoApp> {

  @override
  void initState() {
    super.initState();
    fetchVideosFromDatabase();
  }

  void fetchVideosFromDatabase() async {
    var snapshot = await FirebaseFirestore.instance.collection('YoutubeVideos').get();
    getVideosInDatabase(snapshot.docs);
    if (favoritesVideos.isEmpty) {
      getFavorites();
    }
    setState(() {});
  }

  void getVideosInDatabase(snapshotData) {
    allVideos.clear();

    for (var document in snapshotData) {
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

        allVideos.add(
          VideoData(
            documentID: document.id,
            iconTrueOrFalse: document['isFavorite'],
            controller: _controller,
            title: document['title'],

          ),
        );
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Cream,
      floatingActionButton: null,
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('YoutubeVideos').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return ListView.builder(
            itemCount: allVideos.length + 1,
            itemBuilder: (context, index) {
              if (index < allVideos.length) {
                return buildVideoItem(index);
              }
              else
                return Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(
                    child: Text(
                      'End of videos', // Display a message when the list ends
                      style: TextStyle(fontSize: 18.0),
                    ),
                  ),
                );
            },
          );
        }
      ),
    );
  }

  Widget buildVideoItem(int index) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width / 1.2,
        child: Column(
          children: <Widget> [
            Padding(
              padding: EdgeInsets.only(top: 10, bottom: 5),
              child: Text(
                allVideos[index].title,
                style: TextStyle(
                  fontSize: 16.0,
                  color: appColors.deepBlue,
                ),
              ),
            ),
            YoutubePlayer(
                controller: allVideos[index].controller,
                liveUIColor: Colors.amber,
            ),
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 5, bottom: 2),
                  child: IconButton(
                    icon: Icon(
                      allVideos[index].iconTrueOrFalse ? Icons.thumb_up_alt : Icons.thumb_up_alt_outlined,
                      color: Colors.red,
                      size: 20.0,
                    ),
                    onPressed: () {
                      allVideos[index].iconTrueOrFalse = !allVideos[index].iconTrueOrFalse;
                      setState(() {
                        String docID = allVideos[index].documentID;
                        if (allVideos[index].iconTrueOrFalse == true) {
                          databaseReference.doc(docID).update({
                            'isFavorite': true,
                          });
                          favoritesVideos.add(allVideos[index]);
                        }
                        else {
                          databaseReference.doc(docID).update({
                            'isFavorite': false,
                          });
                          favoritesVideos.remove(allVideos[index]);
                        }
                      });
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5, bottom: 2),
                  child: IconButton(
                    icon: Icon(
                      Icons.thumb_down_alt_outlined,
                      color: Colors.grey,
                      size: 20.0,
                    ),
                    onPressed: () {
                      setState(() {
                        if (favoritesVideos.contains(allVideos[index])) {
                          favoritesVideos.remove(allVideos[index]);
                        }
                        allVideos.remove(index);
                        removeFromDatabase(index);
                        fetchVideosFromDatabase();
                        });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}