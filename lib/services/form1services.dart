import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:wellness1/constraints/constants.dart';
import 'package:wellness1/model/form2_server_model.dart';
import 'package:wellness1/model/heat_map_model.dart';
import 'package:wellness1/model/form1_model.dart';
import 'package:wellness1/model/verifier_survey_model.dart';
import 'package:wellness1/model/verifier_to_admin_response.dart';

class FormServices {
  static Future<List<Form1Model>> getForm1Questions() async {
    try {
      final response = await http.get(Uri.parse(form1url));
      if (response.statusCode == 200) {
        final List<Form1Model> form1Model = form1ModelFromJson(response.body);
        return form1Model;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  static Future<http.Response?> getLoginGeneral(
      String email, String password) async {
    try{
      var request = http.MultipartRequest('POST', Uri.parse(loginurl))
        ..fields['email'] = email
        ..fields['password'] = password;
      http.StreamedResponse response = await request.send();
      http.Response responseInHttp = await http.Response.fromStream(response);
      print('login response : ${responseInHttp.statusCode}');
      print('login response : ${responseInHttp.body}');
      return responseInHttp;
    }catch(e){
      return null;
    }

  }

  static Future<http.Response?> getQuestionByRole(String role) async {
    try{
      var request = http.MultipartRequest('POST', Uri.parse(questionByRoleUrl))
        ..fields['user_role'] = role;
      http.StreamedResponse response = await request.send();
      http.Response responseInHttp = await http.Response.fromStream(response);
      return responseInHttp;
    }catch(e){
      return null;
    }

  }

  static Future<http.Response?> getAllLocation(String uId, String uType,
      String syncedLocations, String loginSync, String surveyStats) async {
    try{
      var request = http.MultipartRequest('POST', Uri.parse(syncLocationUrl))
        ..fields['u_id'] = uId
        ..fields['u_type'] = uType
        ..fields['synced_locations'] = syncedLocations
        ..fields['login_sync'] = loginSync
        ..fields['survey_stats'] = surveyStats;
      http.StreamedResponse response = await request.send();
      http.Response responseInHttp = await http.Response.fromStream(response);
      return responseInHttp;
    }catch(e){
      return null;
    }

  }

  static Future<http.Response> getSurveyAnswers(String role, String id) async {
    var request = http.MultipartRequest('POST', Uri.parse(surveyAnswerUrl))
      ..fields['user_role'] = role
      ..fields['l_id'] = id;
    debugPrint('okdfjg9');

    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    debugPrint('okdfjg');
    return responseInHttp;
  }

  static Future<http.Response> bookMeetingAnalyser(
      String locationId,
      String userId,
      String scheduleDate,
      String scheduleTime,
      String reschedule,
      String invitees,
      String remark) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(bookMeetingAnalyserUrl))
          ..fields['l_id'] = locationId
          ..fields['user_id'] = userId
          ..fields['selectedDate'] = scheduleDate
          ..fields['selectedTime'] = scheduleTime
          ..fields['reschedule'] = reschedule
          ..fields['invites'] = invitees
          ..fields['remarkAV'] = remark;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> updateLocation(
      String userId,
      String locationId,
      String locationName,
      String address1,
      String address2,
      String landmark,
      String subCity,
      String city,
      String pincode) async {
    var request = http.MultipartRequest('POST', Uri.parse(updateLocationUrl))
      ..fields['user_id'] = userId
      ..fields['l_id'] = locationId
      ..fields['l_name'] = locationName
      ..fields['l_addr_1'] = address1
      ..fields['l_addr_2'] = address2
      ..fields['l_landmark'] = landmark
      ..fields['l_subcity'] = subCity
      ..fields['l_city'] = city
      ..fields['l_pincode'] = pincode;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> getAnalyserDashboard(
      String locationId, String userId, String locationDetailId) async {
    var request = http.MultipartRequest('POST', Uri.parse(analyserDashboardUrl))
      ..fields['location_id'] = locationId
      ..fields['user_id'] = userId
      ..fields['location_detail_id'] = locationDetailId;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> setAcceptReject(
      String locationId, String status, String userName, String userId) async {
    var request = http.MultipartRequest('POST', Uri.parse(acceptRejectUrl))
      ..fields['l_id'] = locationId
      ..fields['accept_reject'] = status
      ..fields['broker_name'] = userName
      ..fields['user_id'] = userId;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> addForm1Data(String offlineList) async {
    var request = http.MultipartRequest('POST', Uri.parse(addForm1DataUrl))
      ..fields['form1checklistjson'] = offlineList;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> updateLocationName(
      String locationId, String name) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(updateLocationNameUrl))
          ..fields['l_id'] = locationId
          ..fields['new_location_name'] = name;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> bookMeetingVerifier(
      String locationId,
      String userId,
      String scheduleDate,
      String scheduleTime,
      String invitees,
      String action,
      String remark) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(bookMeetingVerifierUrl))
          ..fields['l_id'] = locationId
          ..fields['user_id'] = userId
          ..fields['selectedDate'] = scheduleDate
          ..fields['selectedTime'] = scheduleTime
          ..fields['invites'] = invitees
          ..fields['l_action'] = action
          ..fields['remarkAV'] = remark;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> getVerifierDashboard(
      String locationId, String userId) async {
    var request = http.MultipartRequest('POST', Uri.parse(verifierDashboardUrl))
      ..fields['location_id'] = locationId
      ..fields['user_id'] = userId;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> addAnalyserSurvey(
      String entity, String remark) async {
    var request = http.MultipartRequest('POST', Uri.parse(analyserSurveyUrl))
      ..fields['analyserEntity'] = entity
      ..fields['remarkAV'] = remark;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> addBrokerLocation(
      String offlineBroker,
      String form1Response,
      List<File> imageFile,
      File? pdfFIle,
      String brokerName,
      List<String> imageName) async {
    int count = 0;
    var request =
        http.MultipartRequest('POST', Uri.parse(addBrokerLocationUrl));
    // for(int i =0; i < imageName.length; i++){
    //   if(imageName[i] != null){
    //     File file = File((await ExtStorage.getExternalStoragePublicDirectory
    //       (ExtStorage.DIRECTORY_PICTURES)) + "/.wellness/compressed" + "/" + imageName[i]);
    //     if(await file.exists()){
    //       request.files.add(await http.MultipartFile.fromPath(
    //           "images$count",
    //           file.path,
    //           contentType: MediaType.parse("image/jpg"),
    //           //filename: imageFile[i].path.split('/').last)
    //           filename: imageName[i])
    //       );
    //       count++;
    //     }
    //   }
    // }
    if (imageFile.length > 0) {
      for (int i = 0; i < imageFile.length; i++) {
        if (imageFile[i] != null) {
          request.files.add(await http.MultipartFile.fromPath(
              "images$count", imageFile[i].path,
              //filename: imageFile[i].path.split('/').last)
              filename: imageName[i]));
          count++;
        }
      }
    }
    if (pdfFIle != null) {
      request.files.add(await http.MultipartFile.fromPath(
          "floorplan", pdfFIle.path,
          filename: pdfFIle.path.split('/').last));
    }
    request.fields['totalImages'] = count.toString();
    request.fields['locationEntity'] = offlineBroker;
    request.fields['form1checklistjson'] = form1Response;
    request.fields['broker_name'] = brokerName;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> addLifeCycleFirstCut(
      File file, String locationId) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(lifeCycleFirstCutUrl));
    if (file != null) {
      request.files.add(await http.MultipartFile.fromPath(
          "life_cycle_first_cut", file.path,
          contentType: MediaType.parse("*/*"),
          filename: file.path.split('/').last));
      request.files.add(await http.MultipartFile.fromPath(
          "life_cycle_first_cut", file.path,
          contentType: MediaType.parse("text/plain"),
          filename: file.path.split('/').last));
    }

    request.files.add(http.MultipartFile.fromString("l_id", locationId,
        contentType: MediaType.parse("text/plain")));

    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> addSWOTAnalysis(
      Form2ServerModel form2serverModel) async {
    var request = await http.post(Uri.parse(addSWOTAnalysisUrl),
        body: jsonEncode(form2serverModel));
    return request;
  }

  static Future<http.Response> updateLocationStage(
      String userId, String locationId, String dateTime) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(updateLocationStageUrl))
          ..fields['user_id'] = userId
          ..fields['l_id'] = locationId
          ..fields['date_time'] = dateTime;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> addVerifierSurvey(
      VerifierSurveyModel model) async {
    var request = await http.post(Uri.parse(addVerifierSurveyUrl),
        body: jsonEncode(model));
    return request;
  }

  static Future<http.Response> addFinalCut(
      File file, String locationDetailId) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(lifeCycleFinalCutUrl));
    if (file != null) {
      request.files.add(await http.MultipartFile.fromPath(
          "life_cycle_final_cut", file.path,
          contentType: MediaType.parse("*/*"),
          filename: file.path.split('/').last));
      request.files.add(await http.MultipartFile.fromPath(
          "life_cycle_final_cut", file.path,
          filename: file.path.split('/').last));
    }

    request.files.add(http.MultipartFile.fromString(
      "ld_id",
      locationDetailId,
    ));

    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> addRateProperty(
      String rateProperty, String rateAnalyser, String ldId) async {
    var request = http.MultipartRequest('POST', Uri.parse(addRateUrl))
      ..fields['ld_id'] = ldId
      ..fields['analyser_rating'] = rateAnalyser
      ..fields['location_rating'] = rateProperty;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> updateHeatMap(
      List<HeatMapModel> model, String ldId) async {
    var request = http.MultipartRequest('POST', Uri.parse(updateHeatMapUrl));
    int count = 0;
    for (int i = 0; i < model.length; i++) {
      if (model[i].fileName != null) {
        request.files.add(await http.MultipartFile.fromPath(
            "heat_map_file_$count", model[i].filePath??"",
            filename: model[i].fileName));
        count++;
      }
    }

    request.files.add(http.MultipartFile.fromString(
      "ld_id",
      ldId,
    ));

    request.files.add(http.MultipartFile.fromString(
      "count",
      count.toString(),
    ));

    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> updateLocationStatusForVerifier(
      VerifierToAdminResponse response) async {
    var request = await http.post(Uri.parse(updateLocationStatusUrl),
        body: jsonEncode(response));
    return request;
  }

  static Future<http.Response> getSingleLocationTimeline(
      String locationId) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(getSingleLocationTimelineUrl))
          ..fields['l_id'] = locationId;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response?> replaceImageAnalyser(
      String userId, String locationId, File newImage, String imageType) async {
    var request = http.MultipartRequest('POST', Uri.parse(updateImageUrl))
      ..fields['user_id'] = userId
      ..fields['l_id'] = locationId
      ..fields['new_image'] = newImage.path
      ..fields['new_image_type'] = imageType;
    if (newImage != null) {
      request.files
          .add(await http.MultipartFile.fromPath("new_image", newImage.path,
              //filename: imageFile[i].path.split('/').last)
              filename: imageType));
      http.StreamedResponse response = await request.send();
      http.Response responseInHttp = await http.Response.fromStream(response);
      return responseInHttp;
    }

    return null;
  }

  static Future<http.Response> uploadVideoAnalyser(
      String userId, String locationId, List<File> videoFiles) async {
    var count = 0 ;
    print(videoFiles);
    var arr = List.filled(videoFiles.length, '');
    for(var i = 0 ; i < videoFiles.length; i++){
      arr[i]=videoFiles[i].path;
    }
    String jsonArry = json.encode(arr);
    print("arrrra $jsonArry");
    var request =
        http.MultipartRequest('POST', Uri.parse(uploadVideoAnalyserurl))
          ..fields['user_id'] = userId
          ..fields['l_id'] = locationId;
          // ..fields['video_files[]'] = videoFiles.toString();
    if (videoFiles != null) {
      for (int i = 0; i < videoFiles.length; i++) {
        if (videoFiles[i] != null) {
          request.files.add(await http.MultipartFile.fromPath(
              "video_files[]", videoFiles[i].path,
              filename: videoFiles[i].path.split('/').last));
          count++;
        }
      }
    }
     /* request.files.add(await http.MultipartFile.fromPath(
          "video_files", videoFiles.path,
          filename: videoFiles.path.split('/').last));
*/

    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
    // return null;
  }

  static Future<http.Response> getApprovedLocationForAnalyser(
      String userId, String locationId) async {
    var request = http.MultipartRequest('POST', Uri.parse(approvedLocationurl))
      ..fields['user_id'] = userId
      ..fields['l_id'] = locationId;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> sendVerifierResponse(
      String locationId,
      String userId,
      String lAction,
      String hotColdMayBe,
      String hotReason,
      String hotScore,
      String coldReason,
      String coldScore,
      String mayBeReason,
      String mayBeScore,
      String remark,
      String remarkAV) async {
    var request =
        http.MultipartRequest('POST', Uri.parse(sendVerifierResponseurl))
          ..fields['l_id'] = locationId
          ..fields['user_id'] = userId
          ..fields['l_action'] = lAction
          ..fields['hot_cold_may'] = hotColdMayBe
          ..fields['hot_reason'] = hotReason
          ..fields['hot_score'] = hotScore
          ..fields['cold_reason'] = coldReason
          ..fields['cold_score'] = coldScore
          ..fields['may_reason'] = mayBeReason
          ..fields['may_score'] = mayBeScore
          ..fields['remark'] = remark
          ..fields['remarkAV'] = remarkAV;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> getIntentForm() async {
    var request = http.MultipartRequest('POST', Uri.parse(getIntentQuestions));
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }
  static Future<http.Response> getIntentFormResponse(var list) async {
    var response = await http.post(Uri.parse(intentFormResponse), body: list);
    print(jsonEncode(list));
    return response;
  }

  static Future<http.Response> sendUpdateLOIForm(var list,String locationId,String user_id) async {
    var response = await http.post(Uri.parse("${sendUpdateLoi}location_id=$locationId&user_id=$user_id"),
        body: jsonEncode(list));
    print(jsonEncode(list));
    print("reponse  ${response.body}");
    return response;
  }

  static Future<http.Response> createContact(
      String firstname,
      String lastname,
      String email,
      String password,
      String donotsendwelcomeemail,
      String permissions,
      String ticket_emails,
      ) async {
    var request =
    http.MultipartRequest('POST', Uri.parse(createTicketContact))
      ..fields['firstname'] = firstname
      ..fields['lastname'] = lastname
      ..fields['email'] = email
      ..fields['password'] = password
      ..fields['donotsendwelcomeemail'] = donotsendwelcomeemail
      ..fields['permissions[]'] = permissions
      ..fields['ticket_emails'] = ticket_emails;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> fetchTickets(
      String userID,listStatus
      ) async {
    var request =
    http.MultipartRequest('POST', Uri.parse("$fetchTicketList/$listStatus"))
      ..fields['id'] = userID;
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }
  static Future<http.Response> createNewTicket(
      String id,
      String subject,
      String department,
      String priority,
      String service,
      String message,
      String userid,
      List<File> attachment
      ) async {
    var request =
    http.MultipartRequest('POST', Uri.parse("$createTicket"))
      ..fields['id'] = id
      ..fields['subject'] = subject
      ..fields['department'] = department
      ..fields['priority'] = priority
      ..fields['service'] = service
      ..fields['message'] = message
      ..fields['userid'] = userid;
    if (attachment != null) {
      for (int i = 0; i < attachment.length; i++) {
        if (attachment[i] != null) {
          request.files.add(await http.MultipartFile.fromPath(
              "attachments[]", attachment[i].path,
              filename: attachment[i].path.split('/').last));
        }
      }
    }

    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> sendPdfToEmail(
      String locationId,Email
      ) async {
    var request =
    http.MultipartRequest('POST', Uri.parse("$sendEmail?location_id=$locationId&send_email=$Email"));
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }
  static Future<http.Response> checkLOI(
      String locationId
      ) async {
    var request =
    http.MultipartRequest('POST', Uri.parse("$checkLetterIntent$locationId"));
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }

  static Future<http.Response> getLOiAnswer(
      String locationId
      ) async {
    var request =
    http.MultipartRequest('POST', Uri.parse("$getLoiAnswer$locationId"));
    http.StreamedResponse response = await request.send();
    http.Response responseInHttp = await http.Response.fromStream(response);
    return responseInHttp;
  }
}
