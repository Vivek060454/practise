import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Body extends StatefulWidget {
  const Body({Key? key}) : super(key: key);

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {

  GoogleMapController? googleMapController;
  var addresses;
  Marker? origin;
  double lat = Get.arguments[0]??0.0;
  double long = Get.arguments[1]??0.0;


  @override
  void initState(){
    super.initState();
  }


  @override
  void dispose() {
    googleMapController?.dispose();
    super.dispose();

  }
  @override
  Widget build(BuildContext context) {
    origin = Marker(
      markerId: MarkerId("Location"),
      position: LatLng(lat, long),
      draggable: false
    );


    return Stack(
      children: [
        GoogleMap(
            markers: {
              if(origin!=null) origin!
            },
            mapType: MapType.terrain,
            scrollGesturesEnabled: true,
            zoomGesturesEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
            initialCameraPosition: CameraPosition(
              target: LatLng(lat, long),
              zoom: 14.5),
            onMapCreated: _onMapCreated,
        )
      ],
    );
  }

  _onMapCreated(controller){
    setState(() {
      googleMapController = controller;
    });
  }
}