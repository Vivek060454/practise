import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';

import 'brokerRatingDetailsBody.dart';

class BrokerRatingDetails extends StatefulWidget {
  const BrokerRatingDetails({Key? key}) : super(key: key);
  static String routeName = "/brokerRatingDetails";

  @override
  _BrokerRatingDetailsState createState() => _BrokerRatingDetailsState();
}

class _BrokerRatingDetailsState extends State<BrokerRatingDetails> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: _onBackPressed,
        child: Scaffold(
          appBar: buildAppBar(),
          body: Body(),
        ),
      ),
    );
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "Location Rating",
        style: TextStyle(
          /*shadows: [
          BoxShadow(
              color: Colors.black.withOpacity(0.7),
              blurRadius: 10.0,
              spreadRadius: 2.0)
        ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w800,
          fontSize: 17.0,
        ),
      ),
    );
  }

  Future<bool> _onBackPressed() async {
    bool shouldNavigate = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
                title: Text('Back'),
                content: Text(
                    "All data will be lost and you will directed to Home Page"),
                actions: <Widget>[
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Go to Home'),
                      onPressed: () => Get.offAll(BrokerHome())),
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Cancel'), onPressed: () => Get.back())
                ]));
    return shouldNavigate ?? false;
  }
}
