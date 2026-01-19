import 'package:cool_alert/cool_alert.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:wellness1/Animation/fade_animation.dart';
import 'package:wellness1/Database/UserLocationDB/user_location_dao.dart';
import 'package:wellness1/Hive/HiveDao/user_location_hive_dao.dart';
import 'package:wellness1/Hive/hiveModel/user_location_hive_model.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/constraints/theme.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/screens/broker/brokerShowLocation/brokerShowLocation.dart';

class Body extends StatefulWidget {
  Body({Key? key}) : super(key: key);

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  TextEditingController citiesSelected = TextEditingController();
  TextEditingController countriesSelected = TextEditingController();
  String selectCity = "";
  String selectCountry = "";
  String fromTo = "From To Location";
  double? lat, long, latMap, longMap;
  List<String> regionList = [];
  List<String> subRegionList = [];
  List<String> allDetails = [];
  List<UserLocationHiveModel> locationModelList = [];
  UserLocationsDao? userLocationsDao;
  TextEditingController locationNameController = TextEditingController();
  TextEditingController buildingNameController = TextEditingController();
  TextEditingController streetNameController = TextEditingController();
  TextEditingController townNameController = TextEditingController();
  TextEditingController cityNameController = TextEditingController();
  TextEditingController landmarkNameController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController otherDetailsController = TextEditingController();
  String cameFrom = "All Details";
  String regionName = Get.arguments[0]??"";
  String subRegionName = Get.arguments[1]??"";
  String fromToLocation = Get.arguments[2]??"";

  @override
  void initState() {
    super.initState();
    // userLocationsDao =
    //     Provider.of<AppDatabase>(context, listen: false).userLocationsDao;
    setState(() {
      citiesSelected.text = regionName;
      countriesSelected.text = subRegionName;
      if (regionName == "") {
        subRegionName = "";
        fromToLocation = "From To Location";
      }
      fromTo = fromToLocation;
      selectCity = regionName;
      selectCountry = subRegionName;
    });

    callLocation();
    // filledData();
  }
  filledData(){
    locationNameController.text='ywyew';
    buildingNameController.text='pragati';
    streetNameController.text='midc';
    townNameController.text='andheri';
    cityNameController.text='mumbai';
    landmarkNameController.text='reliance';
    pinCodeController.text='400093';
    otherDetailsController.text='asdasdasd';
  }

  callLocation() async {
    List<UserLocationHiveModel> regions = [];
    List<String> region = [];
    regionList.clear();
    // final database =
    //     Provider.of<AppDatabase>(context, listen: false).userLocationsDao;
    // regions = await database.getAllLocations();
    final userLocationHiveDao = UserLocationHiveDao();
    regions = userLocationHiveDao.getAllLocations();
    if (regions != null) {
      print(regions.length);
      for (int i = 0; i < regions.length; i++) {
        if (!region.contains(regions.elementAt(i).rName)) {
          region.add(regions.elementAt(i).rName??'');
        }
      }
    }
    setState(() {
      regionList = region;
    });

    if (regionName != "") {
      fetchSubRegion(regionName);
    }
  }

  fetchSubRegion(String text) async {
    // final database =
    //     Provider.of<AppDatabase>(context, listen: false).userLocationsDao;
    List<String> subRegion = [];
    List<UserLocationHiveModel> subRegions = [];
    final userLocationHiveDao = UserLocationHiveDao();
    subRegions = userLocationHiveDao.getAllLocations();
    // subRegions = await database.getAllLocations();
    if (subRegions != null) {
      for (int i = 0; i < subRegions.length; i++) {
        if ((!subRegion.contains(subRegions.elementAt(i).srName)) &&
            subRegions.elementAt(i).rName == text) {
          subRegion.add(subRegions.elementAt(i).srName ??"");
        }
      }
    }
    setState(() {
      subRegionList = subRegion;
    });
  }

  fetchFromTo(String region, String subRegion) async {
    String? s;
    // final database =
    //     Provider.of<AppDatabase>(context, listen: false).userLocationsDao;
    List<UserLocationHiveModel> fetchFromLocation = [];
    // fetchFromLocation = await database.getAllLocations();
    final userLocationHiveDao = UserLocationHiveDao();
    fetchFromLocation = userLocationHiveDao.getAllLocations();
    for (int i = 0; i < fetchFromLocation.length; i++) {
      if (fetchFromLocation.elementAt(i).rName == region &&
          fetchFromLocation.elementAt(i).srName == subRegion) {
        s = (fetchFromLocation.elementAt(i).fromLocation??"") +
            " to " +
            (fetchFromLocation.elementAt(i).toLocation??"");
      }
    }

    setState(() {
      fromTo = s??"";
      if (fromTo.contains("All")) {
        fromTo = "All";
      } else if (fromTo.contains("Not")) {
        fromTo = "Not Specified";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 1,
      height: MediaQuery.of(context).size.height * 1,
      // decoration: boxDecoration(0.0),
      child: regionList.length == 0
          ? Center(
              child: CircularProgressIndicator(color: Colors.white),
            )
          : SingleChildScrollView(child: buildColumn()),
    );
  }

  Widget buildColumn() {
    return Padding(
      padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.07),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          Text(
            "Add Assigned Location",
            style: TextStyle(
              shadows: [
                BoxShadow(
                    color: Colors.white.withOpacity(0.4),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ],
              color: Colors.black,
              fontFamily: "Sofia",
              fontWeight: FontWeight.w800,
              fontSize: 16.0,
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          buildDropDown(
              regionList, citiesSelected, "Select Region", "Search region"),
          SizedBox(
            height: 10.0,
          ),
          buildDropDown(subRegionList, countriesSelected, "Select Sub-Region",
              "Search Sub-Region"),
          SizedBox(
            height: 20.0,
          ),
          FadeAnimation(0.2, _card()),
          SizedBox(
            height: 20.0,
          ),
          buildmainColumn(),
          SizedBox(
            height: 20.0,
          ),
          Padding(
            padding:
                EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.35),
            child: buildSubmitButton(),
          ),
          SizedBox(
            height: 20.0,
          ),
        ],
      ),
    );
  }

  Widget _card() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(right: 15.0),
        child: Stack(
          children: <Widget>[
            Container(
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff66BB68),
                /*gradient: LinearGradient(
                    colors: [Color(0xff42E695), Color(0xff3BB2B8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF15EDED),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],*/
              ),
            ),
            /*Positioned(
              right: 0,
              bottom: 0,
              top: 0,
              child: CustomPaint(
                size: Size(100, 150),
                painter: CustomCardShapePainter(
                    12, Color(0xff42E695), Color(0xff3BB2B8)),
              ),
            ),*/
            Positioned.fill(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Image.asset(
                      'assets/map.png',
                      height: 50.0,
                    ),
                    flex: 2,
                  ),
                  Expanded(
                    flex: 7,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          fromTo,
                          style: TextStyle(
                            shadows: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.4),
                                  blurRadius: 10.0,
                                  spreadRadius: 5.0)
                            ],
                            color: Colors.white,
                            fontFamily: "Sofia",
                            fontWeight: FontWeight.w500,
                            fontSize: 22.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildListTileLocation() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      child: InkWell(
        child: Container(
          decoration: boxDecoration(5.0),
          child: ListTile(
            leading: Icon(
              Icons.location_city,
              size: 35.0,
            ),
            title: Text(
              fromTo,
              style: TextStyle(fontSize: 17.0, color: Colors.black),
            ),
          ),
        ),
      ),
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
                                'Locating address',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text(
                              'Please Wait..',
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

  Widget buildmainColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Add Address",
          style: TextStyle(
            shadows: [
              BoxShadow(
                  color: Colors.white.withOpacity(0.4),
                  blurRadius: 10.0,
                  spreadRadius: 2.0)
            ],
            color: Colors.black,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w800,
            fontSize: 16.0,
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
          0.2,
          buildTextField(
              "Location Name", Icons.home, false, locationNameController),
        ),
        SizedBox(
          height: 20.0,
        ),
        FadeAnimation(
          0.3,
          buildTextField(
              "Building Name", Icons.home_work, false, buildingNameController),
        ),
        SizedBox(
          height: 20.0,
        ),
        FadeAnimation(
          0.4,
          buildTextField(
              "Street Name", Icons.streetview, false, streetNameController),
        ),
        SizedBox(
          height: 20.0,
        ),
        FadeAnimation(
          0.5,
          buildTextField(
              "Town Name", Icons.location_city, false, townNameController),
        ),
        SizedBox(
          height: 20.0,
        ),
        FadeAnimation(
          0.6,
          buildTextField("City or Region Name", Icons.landscape, false,
              cityNameController),
        ),
        SizedBox(
          height: 20.0,
        ),
        FadeAnimation(
          0.7,
          buildTextField("LandMark", Icons.branding_watermark_rounded, false,
              landmarkNameController),
        ),
        SizedBox(
          height: 20.0,
        ),
        FadeAnimation(
            0.8,
            buildTextField(
                "Pin code", Icons.pin_drop, false, pinCodeController)),
        SizedBox(
          height: 20.0,
        ),
        Text(
          "Other Details",
          style: TextStyle(
            shadows: [
              BoxShadow(
                  color: Colors.white.withOpacity(0.7),
                  blurRadius: 10.0,
                  spreadRadius: 2.0)
            ],
            color: Colors.black,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w800,
            fontSize: 16.0,
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        FadeAnimation(
          0.9,
          buildTextField(
              "Other Details", Icons.details, true, otherDetailsController),
        ),
        SizedBox(
          height: 10.0,
        ),
      ],
    );
  }

  Widget buildDropDown(List<String> list,
      TextEditingController editingController, String s, String hints) {
    return Container(
      height: 60,
      padding: EdgeInsets.all(9),
      margin: EdgeInsets.only(right: 15, top: 7),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: Color(0xFFFDFDFD),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ]),
      child: DropdownSearch<String>(
        items: (String text, LoadProps? props) async {
          return list; // ✅ Wrap the list in an async function
        },

        // mode: Mode.MENU,
        // showAsSuffixIcons: false,
        // maxHeight: 300,
        // showSearchBox: true,
        selectedItem: editingController == citiesSelected ? selectCity : selectCountry,

        // dropdownButtonProps: DropdownButtonProps(
        //   icon: Padding(
        //     padding: const EdgeInsets.all(8.0),
        //     child: const Icon(
        //       Icons.keyboard_arrow_down,
        //       size: 24,
        //       color: Colors.black,
        //     ),
        //   ),
        // ),

        popupProps: PopupProps.menu(
          showSearchBox: true,
          searchFieldProps: TextFieldProps(
            decoration: InputDecoration(
              labelStyle: TextStyle(
                shadows: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0,
                  )
                ],
                color: Color(0x451C1A1A),
                fontFamily: "Sofia",
                fontWeight: FontWeight.w800,
                fontSize: 28.0,
              ),
              hintText: hints,
              hintStyle: TextStyle(
                shadows: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.7),
                    blurRadius: 10.0,
                    spreadRadius: 2.0,
                  )
                ],
                color: Colors.black,
                fontFamily: "Sofia",
                fontSize: 15.0,
              ),
            ),
          ),
        ),

        // dropdownSearchDecoration: InputDecoration(
        //   border: InputBorder.none,
        //   labelText: s,
        //   hintStyle: TextStyle(
        //     shadows: [
        //       BoxShadow(
        //         color: Colors.white.withOpacity(0.7),
        //         blurRadius: 10.0,
        //         spreadRadius: 2.0,
        //       )
        //     ],
        //     color: Color(0xA40C0B0B),
        //     fontFamily: "Sofia",
        //     fontWeight: FontWeight.w600,
        //     fontSize: 18.0,
        //   ),
        //   labelStyle: TextStyle(
        //     shadows: [
        //       BoxShadow(
        //         color: Colors.white.withOpacity(0.7),
        //         blurRadius: 10.0,
        //         spreadRadius: 2.0,
        //       )
        //     ],
        //     color: Color(0xA40C0B0B),
        //     fontFamily: "Sofia",
        //     fontWeight: FontWeight.w600,
        //     fontSize: 18.0,
        //   ),
        //   enabledBorder: OutlineInputBorder(
        //     borderSide: BorderSide(width: 1, color: Color(0x451C1A1A)),
        //     borderRadius: const BorderRadius.all(
        //       Radius.circular(8.0),
        //     ),
        //   ),
        //   focusedBorder: OutlineInputBorder(
        //     borderSide: BorderSide(width: 1.0),
        //     borderRadius: const BorderRadius.all(
        //       Radius.circular(8.0),
        //     ),
        //   ),
        //   contentPadding: EdgeInsets.only(left: 8.0),
        // ),

        onChanged: (String? value) {
          setState(() {
            if (editingController == citiesSelected) {
              selectCity = value ?? '';
              editingController.text = value ?? "";
              fetchSubRegion(editingController.text);
              if (selectCountry != "") {
                countriesSelected.text = "";
                selectCountry = "";
              }
              fromTo = "From To Location";
            } else {
              selectCountry = value ?? "";
              editingController.text = value ?? "";
              fromTo = "From To Location";
              fetchFromTo(selectCity, selectCountry);
            }
          });
        },
      )

    );
  }

  Widget buildTextField(String hint, IconData iconData, bool expand,
      TextEditingController controller) {
    return Container(
      height: 65,
      padding: EdgeInsets.all(4),
      margin: EdgeInsets.only(right: 15, top: 7),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: Color(0xFFFDFDFD),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ]),
      child: TextField(
        controller: controller,
        maxLines: expand ? 4 : 1,
        keyboardType:
            hint == "Pin code" ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Color(0x451C1A1A)),
            borderRadius: const BorderRadius.all(
              const Radius.circular(8.0),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 1.0),
            borderRadius: const BorderRadius.all(
              const Radius.circular(8.0),
            ),
          ),
          hintText: hint,
          labelText: hint,
          labelStyle: TextStyle(
            shadows: [
              BoxShadow(
                  color: Colors.white.withOpacity(0.7),
                  blurRadius: 10.0,
                  spreadRadius: 2.0)
            ],
            color: Color(0xA40C0B0B),
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 15.0,
          ),
          hintStyle: TextStyle(
            shadows: [
              BoxShadow(
                  color: Colors.white.withOpacity(0.7),
                  blurRadius: 10.0,
                  spreadRadius: 2.0)
            ],
            color: Color(0xA40C0B0B),
            fontFamily: "Sofia",
            fontWeight: FontWeight.w400,
            fontSize: 15.0,
          ),
          prefixIcon: Icon(
            iconData,
            size: 20.0,
          ),
        ),
      ),
    );
  }

  Widget buildSubmitButton() {
    return InkWell(
        onTap: () {
          validateDetails();
        },
        child: Container(
          width: 50.0,
          height: 50.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(50.0)),
              color: Colors.green,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10.0,
                    spreadRadius: 2.0)
              ]),
          child: Icon(Icons.check),
        ));
  }

  validateDetails() {
    if (selectCity.isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the region Name"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (selectCountry.isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill sub region Name"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (locationNameController.text.trim().isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the location field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (buildingNameController.text.trim().isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the building name field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (streetNameController.text.trim().isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the street name field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (townNameController.text.trim().isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the town name field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (cityNameController.text.trim().isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the city field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (landmarkNameController.text.trim().isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the landmark field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (pinCodeController.text.trim().isEmpty) {
      var snackBar = SnackBar(
        content: Text("Please fill the Pin Code field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (pinCodeController.text.length != 6) {
      var snackBar = SnackBar(
        content: Text("Please fill correct pincode"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (otherDetailsController.text.trim() == "") {
      var snackBar = SnackBar(
        content: Text("Please fill other details field"),
        duration: Duration(seconds: 1),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      allDetails.add(selectCity);
      allDetails.add(selectCountry);
      allDetails.add(locationNameController.text);
      allDetails.add(buildingNameController.text);
      allDetails.add(streetNameController.text);
      allDetails.add(townNameController.text);
      allDetails.add(cityNameController.text);
      allDetails.add(landmarkNameController.text);
      allDetails.add(pinCodeController.text);
      allDetails.add(otherDetailsController.text);
      getLocationId();
      showLocation();
    }
  }

  getLocationId() async {
    final userLocationHiveDao = UserLocationHiveDao();
    var locationId = userLocationHiveDao.getAllLocationsRegionWise(
        selectCity, selectCountry);
    locationModelList = locationId;
  }

  showLocation() async {
    // buildDialog(context);
    CoolAlert.show(
        widget: WillPopScope(
            child: Container(), onWillPop: () => Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Locating Address ');
    String location = buildingNameController.text+" "+
        streetNameController.text+" "+
        landmarkNameController.text+" "+
        townNameController.text+" "+
        cityNameController.text+" "+
        pinCodeController.text;

    print(location);
    try {
      // Replace Geocoder with geocoding package
      List<Location> locations = await locationFromAddress(location);

      if (locations.isNotEmpty) {
        double lat = locations.first.latitude;
        double long = locations.first.longitude;

        // Creating the OfflineBrokerLocationModel with the fetched coordinates
        OfflineBrokerLocationModel offlineModel = OfflineBrokerLocationModel();
        offlineModel.lName = locationNameController.text;
        offlineModel.l_addr_1 = buildingNameController.text;
        offlineModel.l_addr_2 = streetNameController.text;
        offlineModel.l_landmark = landmarkNameController.text;
        offlineModel.l_city = cityNameController.text;
        offlineModel.l_subcity = townNameController.text;
        offlineModel.l_pincode = pinCodeController.text;
        offlineModel.l_other_details = otherDetailsController.text;
        offlineModel.l_lat = lat.toString();
        offlineModel.l_long = long.toString();
        offlineModel.r_id = locationModelList[0].rId;
        offlineModel.sr_id = locationModelList[0].srId;

        // Navigating back and then to BrokerShowLocation screen
        Get.back();
        Get.to(BrokerShowLocation(), arguments: [lat, long, offlineModel, cameFrom]);
      } else {
        // Handle case when no location was found
        throw Exception("Location not found");
      }
    } catch (e) {
      // Handle errors gracefully
      Get.back();
      var snackBar = SnackBar(
        content: Text("Location not found.\nPlease fill in the correct location."),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }
}
