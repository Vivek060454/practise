import 'package:flutter/material.dart';

class BrokerApprovedLocation extends StatefulWidget {
  const BrokerApprovedLocation({Key? key}) : super(key: key);

  @override
  _BrokerApprovedLocationState createState() => _BrokerApprovedLocationState();
}

class _BrokerApprovedLocationState extends State<BrokerApprovedLocation> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: buildAppBar(),
            //body: Body()
        )
    );
  }

  PreferredSizeWidget buildAppBar(){
    return AppBar(
      backgroundColor: Color.fromRGBO(130,185,157, 1),
      title: Text("WF Lead App" , style: TextStyle(color: Colors.black),),
    );
  }
}