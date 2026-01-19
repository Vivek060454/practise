import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:wellness1/Hive/HiveDao/location_details_hive_dao.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/prefrences/user_prefrences.dart';
import 'package:wellness1/screens/drawerScreen/reusable_pdf_widget.dart';
import '../../../Hive/HiveDao/location_form1_hive_dao.dart';
import '../../../Hive/HiveDao/location_form2_hive_dao.dart';
import '../../../Hive/HiveDao/location_status_hive_dao.dart';
import '../../../Hive/HiveDao/user_details_hive_dao.dart';
import '../../../Hive/HiveDao/verifier_response_hive_dao.dart';
import '../../../Hive/hiveModel/location_details_hive_model.dart';
import '../../../Hive/hiveModel/location_form1_hive_model.dart';
import '../../../Hive/hiveModel/location_form2_hive_model.dart';
import '../../../Hive/hiveModel/location_status_hive_model.dart';
import '../../../Hive/hiveModel/user_details_hive_model.dart';
import '../../../Hive/hiveModel/verifier_response_hive_model.dart';

class VerifierDataDetails extends StatefulWidget {
  const VerifierDataDetails({Key? key}) : super(key: key);

  @override
  _VerifierDataDetailsState createState() => _VerifierDataDetailsState();
}

class _VerifierDataDetailsState extends State<VerifierDataDetails> {
  String type = Get.arguments[1]??"";
  String id = Get.arguments[0]??"";
  LocationDetailsHiveDao? locationDetailsHiveDao;
  LocationStatusHiveDao? locationStatusHiveDao;
  UserDetailsHiveDao? userDetailsHiveDao;
  LocationForm1HiveDao? form1HiveDao;
  LocationForm2HiveDao? form2HiveDao;
  VerifierResponseHiveDao? verifierResponseHiveDao;
  List<LocationDetailsHiveModel> locationDetailsModelList = [];
  List<LocationStatusHiveModel> locationStatusModelList = [];
  List<UserDetailsHiveModel> userDetailsModelList = [];
  List<LocationForm1HiveModel> locationForm1ResponseModelList = [];
  List<LocationForm2HiveModel> locationForm2ResponseModelList = [];
  List<VerifierResponseHiveModel>? verifierResponseModelList = [];
  var jsonString, jsonMap;
  bool isLoading =false, noDetails = false;
  int? length;
  List<dynamic> jsonList = [];
  List<String> prefList = [];
  bool _allowWriteFile = false;
  String progress = "";
  Dio dio = Dio();

  @override
  void initState() {
    isLoading = true;
    locationDetailsHiveDao = LocationDetailsHiveDao();
    locationStatusHiveDao = LocationStatusHiveDao();
    userDetailsHiveDao = UserDetailsHiveDao();
    form1HiveDao = LocationForm1HiveDao();
    form2HiveDao = LocationForm2HiveDao();
    verifierResponseHiveDao = VerifierResponseHiveDao();
    fetchDetails();
    super.initState();
  }

  void fetchDetails() async {
    prefList = await UserPreferences.getDataList();
    var details = locationDetailsHiveDao?.getSelectedLocationDetail(id);
    var status = locationStatusHiveDao?.getSelectedLocationStatus(id);
    locationDetailsModelList = details??[];
    locationStatusModelList = status??[];
    var userDetails = userDetailsHiveDao?.getUserDetailsById(locationStatusModelList[0].lAnalyser??"");
    userDetailsModelList = userDetails??[];
    var verifierDetails = verifierResponseHiveDao?.getVerifierResponse(id);
    verifierResponseModelList = verifierDetails;
    if (!((verifierResponseModelList?.length ?? 0) > 0)) {
      noDetails = true;
    }
    print(verifierResponseModelList);
    try {
      jsonList = jsonDecode(locationDetailsModelList[0].heatMapFile??"") as List;
    } catch (e) {
      jsonList = [];
    }
    isLoading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(appBar: buildAppBar(), body: body()));
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "WF Lead App",
        style: TextStyle(
          /* shadows: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w600,
          fontSize: 19.0,
        ),
      ),
    );
  }

  Widget body() {
    return Container(
      width: MediaQuery.of(context).size.width * 1,
      height: MediaQuery.of(context).size.height * 1,
      color: Colors.white30,
      //decoration: boxDecoration(0.0),
      child: isLoading
          ? Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.0,
              ),
            )
          : !noDetails
              ? SingleChildScrollView(child: buildScreen())
              : Center(child: Text("No Details Available")),
    );
  }

  Widget buildScreen() {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 5,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "Filled By: ${userDetailsModelList[0].uName}",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "Verifier Survey Response",
              style: TextStyle(
                shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                color: Colors.black,
                fontFamily: "Sofia",
                fontWeight: FontWeight.w600,
                fontSize: 15.0,
              ),
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          buildQnsAns("1", "Payback Month", verifierResponseModelList?[0].paybackMonth??""),
          buildQnsAns("2", "CAPEX (IN LACS)", verifierResponseModelList?[0].capex??""),
          buildQnsAns("3", "Margin (%)", verifierResponseModelList?[0].margin??""),
          buildQnsAns("4", "No of Staff", verifierResponseModelList?[0].noOfStaff??""),
          buildQnsAns("5", "Business Projected in 1st Month", verifierResponseModelList?[0].businessProjection1??""),
          buildQnsAns("6", "Business Projected in 6 Months", verifierResponseModelList?[0].businessProjection6??""),
          buildQnsAns("7", "Business Projected in 12 Months", verifierResponseModelList?[0].businessProjection12??""),
          buildQnsAns("8", "Business Projected in 60 Months", verifierResponseModelList?[0].businessProjection60??""),
          buildQnsAns("9", "Brand Communication Rating", verifierResponseModelList?[0].ratingBrandCommunication??""),
          buildQnsAns("10", "Business Potential Rating", verifierResponseModelList?[0].ratingBusinessPotential??""),
          buildQnsAns("11", "Comments", verifierResponseModelList?[0].comments??""),
          SizedBox(
            height: 10,
          ),
          type != "3" ? buildPdfView() : Container(),
          type != "3" ? SizedBox(height: 10) : Container(),
          Container(
            margin: EdgeInsets.all(10),
            width: MediaQuery.of(context).size.width * 1,
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
                color: Colors.black45,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFE7DBDB).withOpacity(0.7),
                    blurRadius: 4.0,
                    spreadRadius: 3.0,
                  ),
                ],
                borderRadius: BorderRadius.all(Radius.circular(8.0))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        "* Location Rating : ",
                        style: TextStyle(
                          shadows: [BoxShadow(color: Colors.black.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                          color: Colors.white,
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.0,
                        ),
                      ),
                      Text(
                        "${locationDetailsModelList[0].locationRating} Star",
                        style: TextStyle(
                          // shadows: [
                          //   BoxShadow(
                          //       color: Colors.white.withOpacity(0.7),
                          //       blurRadius: 10.0,
                          //       spreadRadius: 2.0)
                          // ],
                          color: Colors.green,
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.0,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        "* Analyser Rating : ",
                        style: TextStyle(
                          shadows: [BoxShadow(color: Colors.black.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                          color: Colors.white,
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.0,
                        ),
                      ),
                      Text(
                        "${locationDetailsModelList[0].analyserRating} Star",
                        style: TextStyle(
                          // shadows: [
                          //   BoxShadow(
                          //       color: Colors.black.withOpacity(0.7),
                          //       blurRadius: 10.0,
                          //       spreadRadius: 2.0)
                          // ],
                          color: Colors.green,
                          fontFamily: "Sofia",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 15.0,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Divider(
              thickness: 2.0,
              color: Colors.black,
            ),
          ),
          SizedBox(
            height: 15.0,
          ),
          type != "3" ? buildHeatMap() : Container(),
          type != "3" ? SizedBox(height: 10) : Container(),
        ],
      ),
    );
  }

  Widget buildPdfView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Divider(
            thickness: 2.0,
            color: Colors.black,
          ),
        ),
        Container(
          margin: EdgeInsets.only(left: 10),
          child: Text("Life Cycle Final Cut", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17.0)),
        ),
        SizedBox(
          height: 5.0,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Divider(
            thickness: 2.0,
            color: Colors.black,
          ),
        ),
        GestureDetector(
          onTap: () {
            if (locationDetailsModelList[0].lifeCycleFinalCut != null) {
              checkExistence(locationDetailsModelList[0].lifeCycleFinalCut??"", 0);
            }
          },
          child: Container(
            margin: EdgeInsets.all(10),
            height: 70,
            width: MediaQuery.of(context).size.width * 1,
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
                color: Colors.black45,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFE7DBDB).withOpacity(0.7),
                    blurRadius: 4.0,
                    spreadRadius: 3.0,
                  ),
                ],
                borderRadius: BorderRadius.all(Radius.circular(8.0))),
            child: Row(
              children: [
                Icon(Icons.picture_as_pdf, size: 40, color: Colors.redAccent),
                SizedBox(width: 10),
                Flexible(
                    child: Text(
                  locationDetailsModelList[0].lifeCycleFinalCut != null ? "${locationDetailsModelList[0].lifeCycleFinalCut}" : "NA",
                  style: TextStyle(
                    shadows: [BoxShadow(color: Colors.white54.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                    color: Colors.white,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w500,
                    fontSize: 15.0,
                  ),
                ))
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Divider(
            thickness: 2.0,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget buildQnsAns(String qNo, String ques, String ans) {
    return Container(
      width: 320,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0xFFABABAB).withOpacity(0.7),
              blurRadius: 4.0,
              spreadRadius: 3.0,
            ),
          ],
          borderRadius: BorderRadius.all(Radius.circular(15.0))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "$qNo. $ques",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          SizedBox(
            height: 5.0,
          ),
          Text(
            "Answer. ${ans == null ? "NA" : ans}",
            style: TextStyle(
              shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.only(right: 20.0),
          //   child: Divider(
          //     thickness: 2.0,
          //     color: Colors.black,
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget buildHeatMap() {
    return jsonList.length == 0
        ? Container()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(left: 10),
                child: Text(
                  "Heat Map",
                  style: TextStyle(
                    shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 15.0,
                  ),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: Divider(
                  thickness: 2.0,
                  color: Colors.black,
                ),
              ),
              ListView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemCount: jsonList.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: Colors.black45,
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFFE7DBDB).withOpacity(0.7),
                              blurRadius: 4.0,
                              spreadRadius: 3.0,
                            ),
                          ],
                          borderRadius: BorderRadius.all(Radius.circular(15.0))),
                      child: ListTile(
                        onTap: () {
                          checkExistence(jsonList[index], index);
                        },
                        title: Text(
                          "${jsonList[index]}",
                          style: TextStyle(
                            shadows: [BoxShadow(color: Colors.white.withOpacity(0.7), blurRadius: 10.0, spreadRadius: 2.0)],
                            color: Colors.white,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w600,
                            fontSize: 15.0,
                          ),
                        ),
                      ),
                    );
                  }),
            ],
          );
  }

  void checkExistence(String pdfString, int index) async {
    if (pdfString.split('.').last == "jpg") {
      String url = baseUrl + downloadUrl + pdfString;
      print(url);
      String extension = url.substring(url.lastIndexOf("/"));
      getDirectoryPath().then((value) {
        File f = File(value + "$extension");
        if (f.existsSync()) {
          print("Hello");
          // Navigator.push(context, MaterialPageRoute(builder: (context) {
          //   return ImageScreen(f);
          // }));
          Get.to(ImageScreen(), arguments: [f]);
          return;
        } else {
          downloadFile(url, "$value/$extension");
        }
      });
    } else {
      String url = baseUrl + downloadUrl + pdfString;
      String extension = url.substring(url.lastIndexOf("/"));
      getDirectoryPath().then((value) {
        File f = File(value + "$extension");
        if (f.existsSync()) {
          print("verifier_data_details.dart : ${f.path}");
          // Navigator.push(context, MaterialPageRoute(builder: (context) {
          //   return PDFScreen(f.path);
          // }));
          Get.to(PDFScreen(), arguments: [f.path]);
          // Get.to(() => ReusablePDFViewer(
          //       localPdfPath: f.path,
          //     ));
          return;
        } else {
          downloadFile(url, "$value/$extension");
        }
      });
    }
  }

  Future<String> getDirectoryPath() async {
    Directory appDocDirectory = await getApplicationDocumentsDirectory();

    Directory directory = await new Directory(appDocDirectory.path + '/' + 'dir').create(recursive: true);

    return directory.path;
  }

  Future downloadFile(String url, path) async {
    if (!_allowWriteFile) {
      requestWritePermission();
    }
    try {
      await dio.download(url, path, onReceiveProgress: (rec, total) {
        setState(() {
          isLoading = true;
          progress = ((rec / total) * 100).toStringAsFixed(0) + "%";
          print(progress);
          if (progress == "100%") {
            isLoading = false;
          }
        });
      });
      if (!isLoading) {
        var snackBar = SnackBar(
          content: Text('Downloaded, Tap again to Open'),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    } catch (e) {
      print(e.toString());
      printError();
    }
  }

  requestWritePermission() async {
    if (await Permission.storage.request().isGranted) {
      setState(() {
        _allowWriteFile = true;
      });
    } else {
      // Map<Permission, PermissionStatus> statuses = await [
      //   Permission.storage,
      // ].request();
    }
  }
}

class PDFScreen extends StatelessWidget {
  // final String pathPDF;
  // PDFScreen(this.pathPDF);
  // final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    String pathPDF = Get.arguments[0];

    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: PDFView(
        filePath: File(pathPDF).toString(),
      ),
      // child: SfPdfViewer.file(
      //   File(pathPDF),
      //   key: _pdfViewerKey,
      // ),
    );
  }
}

class ImageScreen extends StatelessWidget {
  // final File pathPDF;
  // ImageScreen(this.pathPDF);
  // final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    File pathPDF = Get.arguments[0];
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Image.file(pathPDF, width: MediaQuery.of(context).size.width * 1, height: MediaQuery.of(context).size.height * 1),
    );
  }
}
