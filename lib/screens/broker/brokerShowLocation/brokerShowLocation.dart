import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/screens/broker/brokerShowLocation/brokerShowLocationBody.dart';
import 'package:wellness1/screens/broker/brokerSurveyDetails/brokerSureyDetails.dart';

class BrokerShowLocation extends StatefulWidget {
  BrokerShowLocation({Key? key}) : super(key: key);
  static String routeName = "/brokerShowLocation";

  @override
  _BrokerShowLocationState createState() => _BrokerShowLocationState();
}

class _BrokerShowLocationState extends State<BrokerShowLocation> {
  late String cameFrom;
  late OfflineBrokerLocationModel offline;

  @override
  void initState() {
    super.initState();

    final args = Get.arguments;

    if (args != null && args.length > 3) {
      cameFrom = args[3] ?? "defaultValue";  // Replace defaultValue if needed
      offline = args[2] ?? OfflineBrokerLocationModel();  // Provide a default instance
    } else {
      cameFrom = "defaultValue";
      offline = OfflineBrokerLocationModel(); // Fallback object
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        floatingActionButton:
            cameFrom != "ViewOnMap" ? buildSubmitButton() : Container(),
        body: Body(),
      ),
    ));
  }

  Future<bool> _onBackPressed() async {
    bool shouldNavigate=await showDialog(
        context: context,
        builder: (context) => AlertDialog(
                title: Text('Back'),
                content: Text( cameFrom != "ViewOnMap" ? 'All data will be lost' : 'Go Back'
                   ),
                actions: <Widget>[
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text(
                        cameFrom != "ViewOnMap" ? 'Go to Home' : 'Go Back'
                      ),
                      onPressed: () {
                        if(cameFrom != "ViewOnMap"){
                          Get.offAll(BrokerHome());
                        }else{
                          Get.back(result: true);
                          Get.back();
                        }
                      }
                  ),
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Cancel'), onPressed: () => Get.back())
                ]));
    return shouldNavigate??false;
  }

  Widget buildSubmitButton() {
    return InkWell(
        onTap: () {
          Get.to(BrokerSurveyDetails(),
              arguments: ['Broker', Get.arguments[2], null]);
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: boxDecoration(50.0),
          child: Icon(Icons.check),
        ));
  }
}
