import 'dart:convert';

import 'package:get/get.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/model/approved_location_model.dart';
import 'package:http/http.dart' as http;
import 'package:wellness1/services/form1services.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
class ApprovedLocationController extends GetxController {
  var approvedLocationResponse = ApprovedLocationModel().obs;
  String id = "1";

  Future<ApprovedLocationModel> fetchApprovedLocationResponse(String userId, String locationId) async {
    var responseResult = ApprovedLocationModel();

    // Check for internet connectivity
    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.mobile) || connectivityResult.contains(ConnectivityResult.wifi)) {
      try {
        // Making API call to get approved location
        http.Response response = await FormServices.getApprovedLocationForAnalyser(userId, locationId);
        var jsonString = response.body;
        var jsonMap = json.decode(jsonString);
        responseResult = ApprovedLocationModel.fromJson(jsonMap);

        // Handling success response
        if (response.statusCode == 200 || response.statusCode == 201) {
          return responseResult;
        } else {
          Get.back();
          return responseResult;
        }
      } catch (e) {
        // Handle any potential errors during the API call
        Get.back();
        redSnack("Error occurred: $e");
        return responseResult;
      }
    } else {
      // No internet connection
      Get.back();
      redSnack("Please check your internet connection");
      return responseResult;
    }
  }
}