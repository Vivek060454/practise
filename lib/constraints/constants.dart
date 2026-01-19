import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:get/get.dart';

const kTextColor = Color(0xFF757575);
const kBorderColor = Color.fromRGBO(0, 0, 0, 1);
const kBackgroundColor = Color.fromRGBO(130, 185, 157, 1);
//Main URl https://ksoftpl.com/
//Test URL http://kanishkatech.com/

///main url

// const String baseUrl = "https://ksoftpl.com/wellness/Android";
const String baseUrl = "https://wellness.kanishkatech.com/Android";




///test url
///change url in analyser data details and videoFullScreen for video view
// const String baseUrl = "http://kanishkatech.com/wellness/Android";
// const String baseUrl = "https://ksoftpl.com/wellness_test/Android";
// const String baseUrl = "https://ksoftpl.com/wellness-uat/Android";
// const String baseUrl = "https://wellness-uat.kanishkatech.com/Android";



const String loginurl = "$baseUrl/php_new/login.php";

const String form1url = "$baseUrl/php_new/form1_questions.php";

const String questionByRoleUrl = "$baseUrl/php_new/role_questions_list.php";

const String syncLocationUrl = "$baseUrl/php_new/syncLocations.php";

const String surveyAnswerUrl = "$baseUrl/php_new/survey_answers.php";

const String bookMeetingAnalyserUrl = "$baseUrl/php_new/bookMeetingAnalyser.php";

const String imagePrefix = "/uploaded_photos/";

const String updateLocationUrl = "$baseUrl/php_new/updateLocation.php";

const String analyserDashboardUrl = "$baseUrl/php_new/analyser_dashboard.php";

const String acceptRejectUrl = "$baseUrl/php_new/brokerAcceptReject.php";

const String addForm1DataUrl = "$baseUrl/php_new/add_form1_data.php";

const String updateLocationNameUrl = "$baseUrl/php_new/update_location_name.php";

const String bookMeetingVerifierUrl = "$baseUrl/php_new/bookMeetingVerifier.php";

const String verifierDashboardUrl = "$baseUrl/php_new/verifier_dashboard.php";

const String analyserSurveyUrl = "$baseUrl/php_new/addAnalyserSurvey.php";

const String addBrokerLocationUrl = "$baseUrl/php_new/addLocation.php";

const String lifeCycleFirstCutUrl = "$baseUrl/php_new/update_lifecycle_first_cut.php";

const String addSWOTAnalysisUrl = "$baseUrl/php_new/add_swot_analysis.php";

const String updateLocationStageUrl = "$baseUrl/php_new/update_location_stage.php";

const String addVerifierSurveyUrl = "$baseUrl/php_new/add_verifier_response.php";

const String lifeCycleFinalCutUrl = "$baseUrl/php_new/update_life_cycle_final_cut.php";

const String addRateUrl = "$baseUrl/php_new/update_location_detail_rating.php";

const String downloadUrl = "/uploaded_photos/";

const String updateHeatMapUrl = "$baseUrl/php_new/update_heat_map.php";

const String updateLocationStatusUrl = "$baseUrl/php_new/update_location_status.php";

const String getSingleLocationTimelineUrl = "$baseUrl/php_new/tat_locations.php";

const String updateImageUrl = "$baseUrl/php_new/updateLocationImages.php";

const String uploadVideoAnalyserurl = "$baseUrl/php_new/analyser_video_upload.php";

const String approvedLocationurl = "$baseUrl/php_new/approver_approved_location.php";

const String sendVerifierResponseurl = "$baseUrl/php_new/addVerifierResponse.php";

const String getIntentQuestions = "$baseUrl/php_new/intent-form-question.php";

const String intentFormResponse = "$baseUrl/php_new/intent_form_response.php";

const String createTicketContact = "https://charcoalinfotech.com/myapp/crm/api/clients/form_contact/8/";

const String fetchTicketList = "https://charcoalinfotech.com/myapp/crm/api/clients/tickets/";

const String createTicket = "https://charcoalinfotech.com/myapp/crm/api/clients/add_ticket";

const String sendEmail = "https://wellness-uat.kanishkatech.com/wellness/intent_letter_pdf.php";

const String checkLetterIntent = "$baseUrl/php_new/intent_form_check.php?location_id=";

const String getLoiAnswer = "$baseUrl/php_new/intent_form_response_view.php?location_id=";

const String sendUpdateLoi = "$baseUrl/php_new/intent_form_response_update_answers.php?";

List<String> alphabets = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"];

String question1 = "Proposed Rent in rupees?";
String question2 = "Size of the shop(Carpet in Sqft)?";
String question3 = "Shop Front Size(In Feet)?";
String question4 = "No. of steps?";
String question5 = "Shop Height(In Feet)?";
String question6 = "Flooring/Tile status?";
String question7 = "Loft/Basement carpet area (in Sqft)?";
String question8 = "Status of Building?";
String question9 = "Signboard Space Length(In Feet)?";
String question10 = "Signboard Space Height(In Feet)?";
String question11 = "Location of AC Outdoor Units?";
String question12 = "Parking Space?";
String question13 = "Otla area(min 100 - 150 sq Feet carpet)?";
String question14 = "Water connection ?";
String question15 = "Toilet Available?";
String question16 = "Near by ?";
String question17 = "Enter your remarks for the location";

String question18 = "Rate this Location(based on Business Potential)?";
String question19 = "Good Foot fall in front of the shop?";
String question20 = "Catchment Area Analysis?";
String question21 = "HIG";
String question22 = "MIG";
String question23 = "LIG";
String question24 = "Good number of doctors available?";

List<String> array1 = ["Need to Change", "As it is(Tile in good condition)"];
List<String> array2 = ["Loft", "Basement", "Both", "Provision for Loft", "Not Available"];

List<String> array3 = ["Modern Skyrise", "Market old commercial", "Stand alone building", "Old Resident", "Baithi Chawl"];

List<String> array4 = ["BackSide", "SideWall", "TopWall", "Front"];
List<String> array5 = ["Yes", "No", "Common"];
List<String> array6 = ["Yes", "No", "NA"];
List<String> array7 = ["BMC", "BOREWELL", "BMC AND BOREWELL", "No"];
List<String> array8 = ["Yes", "No", "Common"];
List<String> array9 = ["Bus Stop", "Railway Station", "Signal", "Shopping Complex", "Others"];

String sTAGE_0 = "Broker had added this location";
String sTAGE_1 = "Analyser had closed this location";
String sTAGE_2 = "Analyser have booked site visit for the location ";
String sTAGE_3 = "Broker had rejected the site visit";
String sTAGE_4 = "Broker had accepted the site visit";
String sTAGE_5 = "Analyser had filled survey for the meeting";
String sTAGE_6 = "Verifier had booked site visit for the location";
String sTAGE_7 = "Verifier had closed the location before visiting the site ";
// String sTAGE_8 = "Verifier had declared the location as approved / Rejected";
String sTAGE_8 = "Approver Hot cold maybe ";
String sTAGE_9 = "Verifier had closed location after visiting the site";
String sTAGE_10 = "Verifier location data is pending for approval";
String sTAGE_11 = "Admin approved verifier location data and it is available for meeting";
String sTAGE_12 = "Admin rejected verifier location data";
String sTAGE_13 = "Approver booked a meeting for a location";
String sTAGE_14 = "Approver rejected admin approval request for location";

String stageApproved = "Approver has Accepted this Location";
String stageRejected = "Approver has Rejected this Location";
String stageMayBe = "Approver has selected this location as Maybe";

void redSnack(String msg) {
  Get.snackbar("Error", msg,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackStyle: SnackStyle.GROUNDED,
      duration: Duration(seconds: 3),
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      snackPosition: SnackPosition.TOP);
}

void greenSnack(String msg) {
  Get.snackbar("Success", msg,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackStyle: SnackStyle.GROUNDED,
      duration: Duration(seconds: 2),
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      snackPosition: SnackPosition.TOP);
}

void getSnackBar(BuildContext context, String message) {
  Flushbar(
    borderRadius: BorderRadius.circular(4),
    margin: const EdgeInsets.all(10),
    flushbarPosition: FlushbarPosition.TOP,
    backgroundColor: Colors.green,
    message: message,
    duration: const Duration(seconds: 3),
  ).show(context);
}

class CustomCardShapePainter extends CustomPainter {
  final double radius;
  final Color startColor;
  final Color endColor;

  CustomCardShapePainter(this.radius, this.startColor, this.endColor);

  @override
  void paint(Canvas canvas, Size size) {
    var radius = 24.0;

    var paint = Paint();
    paint.shader = ui.Gradient.linear(Offset(0, 0), Offset(size.width, size.height), [HSLColor.fromColor(startColor).withLightness(0.8).toColor(), endColor]);

    var path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width - radius, size.height)
      ..quadraticBezierTo(size.width, size.height, size.width, size.height - radius)
      ..lineTo(size.width, radius)
      ..quadraticBezierTo(size.width, 0, size.width - radius, 0)
      ..lineTo(size.width - 1.5 * radius, 0)
      ..quadraticBezierTo(-radius, 2 * radius, 0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
