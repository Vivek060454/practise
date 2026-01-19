import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/Approver/approver_home.dart';
import 'package:wellness1/screens/Verifier/verifierHome/verifierHome.dart';
import 'package:wellness1/screens/analyser/analyserHome/analyser_home.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';

class TrainingVideoScreen extends StatefulWidget {
  @override
  _TrainingVideoScreenState createState() => _TrainingVideoScreenState();
}

class _TrainingVideoScreenState extends State<TrainingVideoScreen> {
  VideoPlayerController? videoPlayerController;
  Future<void>? videoPlayerFuture;
  String from= Get.arguments[0]??"";
  String type = Get.arguments[1]??"";



   @override
   void initState()  {
     super.initState();
     videoPlayerController = VideoPlayerController.asset(
         'assets/video/welcome.mp4');
     videoPlayerFuture = videoPlayerController?.initialize();
     videoPlayerController?.setLooping(false);
     videoPlayerController?.play();

   }

   @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => Future.value(false),
      child: Scaffold(
        appBar:  AppBar(
          backgroundColor:  Color(0xff4CAF50),
          title: Text(
            "WELCOME",
          ),
           automaticallyImplyLeading: false,
        ),
          body: Center(
            child: FutureBuilder(
              future: videoPlayerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  videoPlayerController?.addListener(() {checkVideo();});
                  return AspectRatio(
                    aspectRatio: videoPlayerController?.value.aspectRatio??9/9,
                    child: VideoPlayer(videoPlayerController ?? VideoPlayerController.network('')),

                  );
                } else {
                  return Center(child: CircularProgressIndicator());
                }

              },
            ),
          ),
      ),
    );
   }
  Future<void> checkVideo() async {
    if (videoPlayerController != null && videoPlayerController!.value.isInitialized) {
      if (videoPlayerController!.value.position == Duration.zero) {
        print('video Started');
      }

      if (videoPlayerController!.value.position == videoPlayerController!.value.duration) {
        print('video Ended');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Training Video Completed"),
            duration: Duration(seconds: 2),
          ),
        );

        addFirstSeen();

        if (from == 'login') {
          switch (type) {
            case "3":
              Get.offAll(BrokerHome());
              break;
            case "4":
              Get.offAll(AnalyserHome());
              break;
            case "5":
              Get.offAll(VerifierHome());
              break;
            case "9":
              Get.offAll(ApproverHome());
              break;
          }
        } else {
          Get.back();
        }
      }
    }
  }


  void addFirstSeen() async {
   await UserPreferences.setFirstSeenStatus(true);
  }
  @override
  void dispose() {
    videoPlayerController?.dispose();
    super.dispose();
  }

}