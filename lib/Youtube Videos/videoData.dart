import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

final databaseReference = FirebaseFirestore.instance.collection('Videos');

late List<VideoData> allVideos = []; // List for all of the videos in the database
late List<VideoData> favoritesVideos = [ ]; // List that holds the videos the user liked



class VideoData {
  late String documentID;
  late bool iconTrueOrFalse;
  late YoutubePlayerController controller;
  late String title;

  VideoData({required this.iconTrueOrFalse, required this.controller, required this.title, required this.documentID});
}

void getFavorites() {
  favoritesVideos.clear();
  for (int i = 0; i < allVideos.length; ++i) {
    if (allVideos[i].iconTrueOrFalse == true) {
      favoritesVideos.add(allVideos[i]);
    }
  }
}