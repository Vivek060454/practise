import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoFullScreen extends StatefulWidget {
  const VideoFullScreen({Key? key}) : super(key: key);

  @override
  State<VideoFullScreen> createState() => _VideoFullScreenState();
}

class _VideoFullScreenState extends State<VideoFullScreen> {
  late VideoPlayerController videoPlayerController;
  late Future<void> videoPlayerFuture;

  // Make sure video is a full URL
   String? id;
 String? video;
  final String baseUrl = "https://wellness-uat.kanishkatech.com/wellness/Android/uploaded_videos/";

  @override
  void initState() {
    super.initState();
    id = Get.arguments[0];
    final videoFilename = Get.arguments[1];
    video = "$baseUrl$videoFilename";
log('message$video');
    videoPlayerController =  VideoPlayerController.networkUrl(Uri.parse(
      video??''))
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
    videoPlayerFuture = videoPlayerController.initialize();
    videoPlayerController.setLooping(true);
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff4CAF50),
        title: const Text(
          "WF Lead App",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 19.0,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                margin: const EdgeInsets.all(10),
                child: FutureBuilder(
                  future: videoPlayerFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done) {
                      return AspectRatio(
                        aspectRatio: videoPlayerController.value.aspectRatio,
                        child: GestureDetector(
                          onTap: () {
                            if (videoPlayerController.value.isPlaying) {
                              videoPlayerController.pause();
                            } else {
                              videoPlayerController.play();
                            }
                            setState(() {});
                          },
                          child: VideoPlayer(videoPlayerController),
                        ),
                      );
                    } else {
                      return const Center(child: CircularProgressIndicator());
                    }
                  },
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (videoPlayerController.value.isPlaying) {
                videoPlayerController.pause();
              } else {
                videoPlayerController.play();
              }
              setState(() {});
            },
            child: Icon(
              videoPlayerController.value.isPlaying
                  ? Icons.pause_circle_filled
                  : Icons.play_circle_outline,
              color: Colors.black,
              size: 70,
            ),
          ),
          const SizedBox(height: 13),
        ],
      ),
    );
  }
}
