import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/services/form1services.dart';

class TimeLineView extends StatefulWidget {
  const TimeLineView({Key? key}) : super(key: key);

  @override
  _TimeLineViewState createState() => _TimeLineViewState();
}

class _TimeLineViewState extends State<TimeLineView> {
  String id = Get.arguments[0]??"";

  bool loading=false;
  var success;
  @override
  void initState() {
    loading = true;
    fetchDetail();
    super.initState();
  }

  fetchDetail() async {
    var response = await FormServices.getSingleLocationTimeline(id);

    if (response.statusCode == 200) {
      var jsonString = response.body;
      var jsonMap = jsonDecode(jsonString);
      success = jsonMap['success'];
    }
    loading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Container(
        // decoration: boxDecoration(0.0),
        child: loading
            ? Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              )
            : buildView(),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: Text(
        'WF Lead App',
        style: TextStyle(
          /*shadows: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w500,
          fontSize: 18.0,
        ),
      ),
      backgroundColor: Color(0xff4CAF50),
    );
  }

  buildView() {
    return ListView.builder(
        itemCount: success.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
                color: Color(0xFFFDFDFD),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10.0,
                      spreadRadius: 2.0)
                ]),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Icon(
                    Icons.circle,
                    color: success[index]['answered_on'] != null ? Colors.green : Colors.red,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "${success[index]['question']}",
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 18),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Expected Date : ${success[index]['tat_date']??""}",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Answer : ${success[index]['answer']??""}",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Actual Date : ${success[index]['answered_on']??""}",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Remark : ${success[index]['remark']??""}",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      SizedBox(
                        height: 2,
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
