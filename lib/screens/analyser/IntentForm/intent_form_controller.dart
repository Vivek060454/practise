import 'dart:convert';

import 'package:get/get.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:wellness1/screens/analyser/IntentForm/intent_form_model.dart';
import 'package:wellness1/services/form1services.dart';

class IntentFormController extends GetxController {
  var intentFormQuestionResponse = IntentFormModel().obs;
  String id = "1";

  Future<IntentFormModel> fetchIntentFormResponse() async {

    var responseResult = IntentFormModel();

    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.mobile) || connectivityResult.contains(ConnectivityResult.wifi)) {
      http.Response response = await FormServices.getIntentForm();
      var jsonString = response.body;
      var jsonMap = json.decode(jsonString);
      responseResult = IntentFormModel.fromJson(jsonMap);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return responseResult;
      } else {
        Get.back();
        return responseResult;
      }
    } else {
      Get.back();
      redSnack("Please check your internet connection");
      return responseResult;

    }
  }
}