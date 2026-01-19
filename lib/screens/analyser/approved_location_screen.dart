import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/model/approved_location_model.dart';
import 'package:wellness1/screens/analyser/approved_location_controller.dart';

class ApprovedLocationScreen extends StatefulWidget {
  const ApprovedLocationScreen({super.key});

  @override
  _ApprovedLocationScreenState createState() => _ApprovedLocationScreenState();
}

class _ApprovedLocationScreenState extends State<ApprovedLocationScreen> {
  String userId = Get.arguments[0]??"";
  Icon actionIcon = Icon(Icons.search);
  final approvedLocationController = Get.put(ApprovedLocationController());
  TextEditingController searchController = TextEditingController();
  List<ApprovedLocationModel> allLocationStatusList = [];
  List<ApprovedLocationModel> allLocationWaitingList = [];
  List looooo = [];
  Widget appBarTitle = Text(
    "Approved Location",
    style: TextStyle(
      shadows: [
        BoxShadow(
            color: Colors.black.withValues(alpha: 0.7),
            blurRadius: 10.0,
            spreadRadius: 2.0)
      ],
      color: Colors.white,
      fontFamily: "Sofia",
      fontWeight: FontWeight.w800,
      fontSize: 18.0,
    ),
  );

  @override
  void initState() {
    fetchData();
    getApprovedLocationData();

    super.initState();
  }
  Future<ApprovedLocationModel> getApprovedLocationData() async {
    return await approvedLocationController.fetchApprovedLocationResponse(userId,"10");
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: FutureBuilder<ApprovedLocationModel>(
          future:
          ApprovedLocationController().fetchApprovedLocationResponse(userId, "10"),
          builder: (context, value) {
              if (!value.hasData) {
              return Center(
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.all(Radius.circular(15)),
                      color: Colors.white
                    ),
                    child: const CupertinoActivityIndicator()),
              );
            } else {
                for (int i = 0; i <(value.data?.data?.length ??0); i++) {
                  if (value.data != null) {
                  allLocationStatusList.add(value.data!);
                }

                }
             return ListView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemCount: value.data?.data?.length ??0,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                      },
                      child: Container(
                        margin: EdgeInsets.all(15),
                        width: MediaQuery.of(context).size.width * 0.9,
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withValues(alpha: 0.7),
                                  blurRadius: 10.0,
                                  spreadRadius: 4.0)
                            ],
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(15.0))),
                        //height: 270,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 5,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0, top: 5.0),
                              child: Text(
                                value.data?.data?[index].lCode ??"",
                                style: TextStyle(
                                  shadows: [
                                    BoxShadow(
                                        color: Colors.white10.withValues(alpha: 0.4),
                                        blurRadius: 10.0,
                                        spreadRadius: 2.0)
                                  ],
                                  color: Colors.green,
                                  fontFamily: "Sofia",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.0,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Text(
                                "Location Name:  ${allLocationStatusList[index].data?[index].lName ??""}",
                                style: TextStyle(
                                  shadows: [
                                    BoxShadow(
                                        color: Colors.white.withValues(alpha: 0.4),
                                        blurRadius: 10.0,
                                        spreadRadius: 2.0)
                                  ],
                                  color: Colors.black38,
                                  fontFamily: "Sofia",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15.0,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 7.0,right: 7
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Broker Name:   ",
                                    style: TextStyle(
                                      shadows: [
                                        BoxShadow(
                                            color: Colors.white.withValues(alpha: 0.4),
                                            blurRadius: 10.0,
                                            spreadRadius: 2.0)
                                      ],
                                      color: Colors.black45,
                                      fontFamily: "Sofia",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.0,
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      allLocationStatusList[index].data?[index].brokerName??"",
                                      style: TextStyle(
                                        shadows: [
                                          BoxShadow(
                                              color: Colors.white.withValues(alpha: 0.4),
                                              blurRadius: 10.0,
                                              spreadRadius: 2.0)
                                        ],
                                        color: Colors.black45,
                                        fontFamily: "Sofia",
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "Score:  ${allLocationStatusList[index].data?[index].lPercentage ??0} %",
                                    style: TextStyle(fontSize: 15.0, color: Colors.green),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 10.0),
                                  child: Text(
                                    "${allLocationStatusList[index].data?[index].lCreatedTime ??"0"}",
                                    style: TextStyle(
                                      shadows: [
                                        BoxShadow(
                                            color: Colors.white.withValues(alpha: 0.4),
                                            blurRadius: 10.0,
                                            spreadRadius: 2.0)
                                      ],
                                      color: Colors.green,
                                      fontFamily: "Sofia",
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            // fillStatus(
                            //     allLocationStatusList[index].lStage,
                            //     allLocationStatusList[index].lHotColdMaybe,
                            //     allLocationStatusList[index].remark,
                            //     allLocationStatusList[index].remarkAV),
                          ],
                        ),
                      ),
                    );
                  });
            }
            //
          }),
    );

  }
  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff123456),
      title: appBarTitle,
    );
  }

  displayLocationByName(String name) {
    List<ApprovedLocationModel> location = [];
    for (int i = 0; i < (allLocationStatusList[i].data?.length ??0); i++) {
      if ((allLocationStatusList[i].data?[i].lName??"").toLowerCase() == name.toLowerCase()) {
        location.add(allLocationStatusList[i]);
      }
    }
     allLocationStatusList = location;
    setState(() {});
  }
  void fetchData() async{
    await approvedLocationController.fetchApprovedLocationResponse(userId, "10");


  }
}
