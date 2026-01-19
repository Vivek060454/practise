import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';

import 'brokerFormDetailsBody.dart';

class BrokerFormDetails extends StatefulWidget {
  const BrokerFormDetails({ Key? key }) : super(key: key);
  static String routeName = "/brokerFormCheckList";

  @override
  _BrokerFormDetailsState createState() => _BrokerFormDetailsState();
}

class _BrokerFormDetailsState extends State<BrokerFormDetails> {

  String cameFrom = Get.arguments[0]??"";
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: _onBackPressed,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: buildAppBar(),
          body: Body(),
        ),
      ),
    );
  }

  AppBar buildAppBar(){
    return AppBar(
      title: Text("Form CheckList",style: TextStyle(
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
      ),),
      backgroundColor: Color(0xff4CAF50),
    );
  }

  Future<bool> _onBackPressed() async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Back'),
        content: Text("All data will be lost"),
        actions: <Widget>[
          ElevatedButton(
            child: Text(
              cameFrom == "Broker" ? 'Go to Home' : 'Go to Dashboard',
            ),
            onPressed: () {
              if (cameFrom == "Broker") {
                Get.offAll(BrokerHome());
                Navigator.of(context).pop(false); // Close dialog & return false
              } else {
                Get.back(result: true);
                Get.back(result: false);
              }
            },
          ),
          ElevatedButton(
            child: Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(false), // Close & return false
          ),
        ],
      ),
    ).then((value) => value ?? false); // Ensure a bool is always returned
  }


}