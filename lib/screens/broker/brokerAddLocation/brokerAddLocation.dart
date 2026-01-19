import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/screens/broker/brokerAddLocation/brokerAddLocationBody.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';

class BrokerAddLocation extends StatefulWidget {
  BrokerAddLocation({Key? key}) : super(key: key);
  static String routeName = "/brokerAddLocation";

  @override
  _BrokerAddLocationState createState() => _BrokerAddLocationState();
}

class _BrokerAddLocationState extends State<BrokerAddLocation> {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: WillPopScope(
          onWillPop: _onBackPressed,
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: buildAppBar(),
            body: Body()
          ),
        )
    );
  }

  Future<bool> _onBackPressed() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Back'),
        content: Text("All data will be lost and you will be directed to Home Page"),
        actions: <Widget>[
          // ignore: deprecated_member_use
          ElevatedButton(
            child: Text('Go to Home'),
            onPressed: () {
              Get.offAll(BrokerHome());
              // Returning true when user goes to home
            },
          ),
          // ignore: deprecated_member_use
          ElevatedButton(
            child: Text('Cancel'),
            onPressed: () {
              // Returning false when user cancels
             Get.back();
            },
          ),
        ],
      ),
    );

    // Returning the result from the dialog (either true or false)
    return result ?? false;
  }


  PreferredSizeWidget buildAppBar(){
    return AppBar(
      backgroundColor:Color(0xff4CAF50),
      title: Text("Location Address" , style: TextStyle(
       /* shadows: [
          BoxShadow(
              color: Colors.black.withOpacity(0.7),
              blurRadius: 10.0,
              spreadRadius: 2.0)
        ],*/
        color: Colors.white,
        fontFamily: "Sofia",
        fontWeight: FontWeight.w600,
        fontSize: 20.0,
      ),),
    );
  }
}