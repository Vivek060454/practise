import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wellness1/model/image_model.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/screens/broker/brokerRatingDetails/brokerRatingDetails.dart';
import 'package:wellness1/services/form1services.dart';

class BrokerPdfDetails extends StatefulWidget {
  const BrokerPdfDetails({Key? key}) : super(key: key);
  static String routeName = "/brokerPdfDetails";

  @override
  _BrokerPdfDetailsState createState() => _BrokerPdfDetailsState();
}

class _BrokerPdfDetailsState extends State<BrokerPdfDetails> {
  String cameFrom = Get.arguments[0]??"";
  String pdfString = "";
  File? pdfFile;
  String ans = "";
  String pdfResult = "";
  OfflineBrokerLocationModel offline = Get.arguments[1] ??OfflineBrokerLocationModel() ;
  String form1Response = Get.arguments[2]??"";
  List<File> file = Get.arguments[3]??[];
  List<ImageModel> imageModelList = Get.arguments[4]??[];
  String displayAns = "";
  String id = Get.arguments[5]??'';
  String lDId = Get.arguments[6]??'';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: _onBackPressed,
        child: Scaffold(
          appBar: buildAppBar(),
          body: Container(
            width: MediaQuery.of(context).size.width * 1,
            height: MediaQuery.of(context).size.height * 1,
            child: Center(
              child: Container(
                child: pdfString != ""
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Click to file to Remove',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 18.0),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          InkWell(
                            onTap: () {
                              deleteDialogPopUp();
                            },
                            child: Container(
                              width: 100.0,
                              height: 100.0,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFFABABAB).withOpacity(0.7),
                                    blurRadius: 4.0,
                                    spreadRadius: 3.0,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.picture_as_pdf,
                                  size: 80.0,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.0,
                          ),
                          Text(
                            displayAns,
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 18.0),
                          )
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              requestPermission();
                              // pickPdfFromStorage();
                            },
                            child: Container(
                              width: 100.0,
                              height: 100.0,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFFABABAB).withOpacity(0.7),
                                    blurRadius: 4.0,
                                    spreadRadius: 3.0,
                                  ),
                                ],
                              ),

                              // decoration: containerDecoration(),
                              child: Center(
                                child: Icon(
                                  Icons.add,
                                  size: 50.0,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.0,
                          ),
                          Text(
                            "Attach Required Pdf(Max 10mb)",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 18.0),
                          )
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void deleteDialogPopUp() {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "Delete ?",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              ListTile(
                title: Text(
                  "Click here to remove the picture",
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w800,
                    fontSize: 17.0,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    displayAns = "";
                    ans = "";
                    pdfString = "";
                    pdfFile = null;
                  });
                },
              ),
            ],
          );
        });
  }

  AppBar buildAppBar() {
    return AppBar(
      title: Text(
        cameFrom == "Broker"
            ? "Attach Floor Plan"
            : cameFrom == "Analyser"
                ? "Attach Lifecycle First Cut"
                : cameFrom == "HeatMap"
                    ? "Attach Heat Map"
                    : "Attach Lifecycle Finalization",
        style: TextStyle(
          /* shadows: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w800,
          fontSize: 16.0,
        ),
      ),
      backgroundColor: Color(0xff4CAF50),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: InkWell(
            onTap: () {
              if (cameFrom == "Broker") {
                offline.l_floor_plan = ans;
                print(ans);
                Get.to(BrokerRatingDetails(), arguments: [
                  "Broker",
                  offline,
                  form1Response,
                  file,
                  pdfFile,
                  imageModelList
                ]);
              } else if (ans == "") {
                var snackBar = SnackBar(
                    duration: Duration(
                      seconds: 2,
                    ),
                    content: Text("Please upload a pdf!"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                if (cameFrom == "Analyser") {
                  uploadToServer(pdfFile ?? File("path"));
                } else if (cameFrom == "Final") {
                  uploadFinalToServer(pdfFile ?? File("path"));
                }
              }
            },
            child: Icon(
              Icons.check,
              color: Colors.white,
              size: 30.0,
            ),
          ),
        )
      ],
    );
  }

  buildDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
              height: 100,
              color: Colors.white70,
              child: Center(
                child: Padding(
                  padding:
                      const EdgeInsets.only(top: 15.0, left: 20.0, right: 15.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: Colors.black,
                        strokeWidth: 4,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            Flexible(
                              child: Text(
                                'Sending Data to Server',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text(
                              'Please Wait...',
                              style:
                                  TextStyle(fontSize: 16, color: Colors.black),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )),
        );
      },
    );
  }

  void uploadToServer(File pdfFile) async {
    buildDialog(context);
    var response = await FormServices.addLifeCycleFirstCut(pdfFile, id);
    Get.back();
    if (response.statusCode == 200) {
      var snackBar = SnackBar(
        content: Text("Updated"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: true);
    } else {
      print(response.body);
      var snackBar = SnackBar(
        content: Text("Failed To Add"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: false);
    }
  }

  void uploadFinalToServer(File pdfFile) async {
    buildDialog(context);
    var response = await FormServices.addFinalCut(pdfFile, lDId);
    Get.back();
    if (response.statusCode == 200) {
      print(response.body);
      var snackBar = SnackBar(
        content: Text("Updated"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: true);
    } else {
      print(response.body);
      var snackBar = SnackBar(
        content: Text("Failed To Add"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Get.back(result: false);
    }
  }

  Future<String> fetchPath() async {
    // String path = await ExtStorage.getExternalStoragePublicDirectory(
    //     ExtStorage.DIRECTORY_DOWNLOADS);
    Directory? path = await getExternalStorageDirectory();
    return path?.path ?? "";
  }



  Future<void> requestPermission() async {
    if (Platform.isAndroid && await _isAndroid10OrAbove()) {
      pickPdfFromStorage();
      return;
    }

    PermissionStatus status = await Permission.storage.status;

    if (status.isGranted) {
      pickPdfFromStorage();
      return;
    }

    if (status.isDenied || status.isPermanentlyDenied) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Permission Required'),
          content: Text('Please grant storage permission to pick PDF files.'),
          actions: <Widget>[
            Container(
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  openAppSettings();
                },
                child: Text(
                  'Open Settings',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel', style: TextStyle(color: Colors.lightGreen)),
            ),
          ],
        ),
      );
      return;
    }

    status = await Permission.storage.request();
    if (status.isGranted) {
      pickPdfFromStorage();
    } else {
      print('Storage permission denied');
    }
  }

  Future<bool> _isAndroid10OrAbove() async {
    final deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    return androidInfo.version.sdkInt >= 29;
  }

  void pickPdfFromStorage() async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);

    if (result != null) {
      File file = File(result.files.single.path ?? "");
      checkSize(file, result);
    }
  }

  void checkSize(File file, FilePickerResult result) async {
    int results = await file.length();
    if (results > 10 * 1000 * 1000) {
      var snackBar = SnackBar(
        content: Text("Size Limit Exceeded"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      pdfFile = file;
      pdfString = result.toString();
      String str = pdfFile.toString();
      pdfResult = result.files.single.path ?? "";
      for (int i = file.parent.path.length + 8; i < str.length - 1; i++) {
        ans += str[i];
      }
      String path = await fetchPath();
      displayAns = ans;
      ans = path + "/" + ans;
      setState(() {});
    }
  }

  Future<bool> _onBackPressed() async {
    bool shouldNavigate = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
                title: Text('Back'),
                content: Text("All data will be lost"),
                actions: <Widget>[
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text(cameFrom == "Broker"
                          ? 'Go to Home'
                          : 'Go to Dashboard'),
                      onPressed: () {
                        if (cameFrom == "Broker") {
                          Get.offAll(BrokerHome());
                        } else if (cameFrom == "Analyser") {
                          Get.back(result: true);
                          Get.back(result: false);
                        } else {
                          Get.back(result: true);
                          Get.back(result: false);
                        }
                      }),
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Cancel'), onPressed: () => Get.back())
                ]));
    return shouldNavigate ?? false;
  }
}
