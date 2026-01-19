import 'dart:convert';
import 'dart:io';

import 'package:cool_alert/cool_alert.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wellness1/services/form1services.dart';

class RaiseTicket extends StatefulWidget {
  const RaiseTicket({Key? key}) : super(key: key);

  @override
  State<RaiseTicket> createState() => _RaiseTicketState();
}

class _RaiseTicketState extends State<RaiseTicket> {
  String id = Get.arguments[0]??"";
  TextEditingController subjectController = TextEditingController();
  // List<String> priorityList = ["Low", "Medium", "High"];
  // TextEditingController priorityController = TextEditingController();
  TextEditingController ticketBoxController = TextEditingController();
  List<String> fileNameList = ["No File Chosen"];
  List<String> priorityList = ["Low", "Medium", "High"];
  String? status;
  String? selectedValue;
  List<File> xFileList = [];
  String? priority;
  String attachment0='';
  String attachment1='';
  String attachment2='';
  String attachment3='';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: buildAppBar(),
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(left : 15.0, right : 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // TOP GAP
                            SizedBox(
                              height: 20,
                            ),

                            // SUBJECT
                            Text('Subject', style: TextStyle( fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                                color: Colors.black,
                                fontSize: 15)),
                            Container(
                              margin: EdgeInsets.only(top: 7),
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10.0)),
                                  color: Color(0xFFFDFDFD),
                              ),
                              child: TextField(
                                controller: subjectController,
                                //maxLines: expand ? 4 : 1,
                                keyboardType: TextInputType.text,
                                //hint == "Pin code" ? TextInputType.number : TextInputType.text,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 1, color: Color(0x451C1A1A)),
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
                                  hintText: "Subject",
                                  labelText: "Subject",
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
                                  // prefixIcon: Icon(
                                  //   iconData,
                                  //   size: 20.0,
                                  // ),
                                ),
                              ),
                            ),
                            

                            // GAP
                            SizedBox(
                              height: 30,
                            ),

                            // Priority DropDown
                            Text('Select Priority', style: TextStyle( fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                                color: Colors.black,
                                fontSize: 15)),
                            Container(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton2(
                                  isExpanded: true,
                                  hint: Row(
                                    children: const [
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Expanded(
                                        child: Text(
                                          'Select Priority',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  items: priorityList
                                      .map((item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                                      .toList(),
                                  value: selectedValue,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedValue = value as String;
                                    });
                                  },
                                  iconStyleData: IconStyleData(
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down_sharp,
                                    ),
                                    iconSize: 25,
                                    iconEnabledColor: Colors.black,
                                    iconDisabledColor: Colors.black,
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    maxHeight: 200,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: const Color.fromRGBO(242, 242, 242, 1),
                                    ),
                                    elevation: 8,
                                    offset: const Offset(0, 0),
                                  ),
                                  menuItemStyleData: const MenuItemStyleData(
                                    height: 40,
                                    padding: EdgeInsets.symmetric(horizontal: 14),
                                  ),
                                  // buttonHeight: 50,
                                  // buttonPadding: const EdgeInsets.only(left: 14, right: 14),
                                  // buttonDecoration: BoxDecoration(
                                  //   borderRadius: BorderRadius.circular(14),
                                  //   border: Border.all(
                                  //     color: Colors.black26,
                                  //   ),
                                  //   color: Color.fromRGBO(242, 242, 242, 1),
                                  // ),
                                  // buttonElevation: 2,
                                  // itemHeight: 40,
                                  // itemPadding: const EdgeInsets.only(left: 14, right: 14),
                                  // dropdownMaxHeight: 200,
                                  //
                                  // dropdownPadding: null,
                                  // dropdownDecoration: BoxDecoration(
                                  //   borderRadius: BorderRadius.circular(14),
                                  //   color: Color.fromRGBO(242, 242, 242, 1),
                                  // ),
                                  // dropdownElevation: 8,
                                  // scrollbarRadius: const Radius.circular(40),
                                  // scrollbarThickness: 6,
                                  // scrollbarAlwaysShow: true,
                                  // offset: const Offset(0, 0),
                                ),
                              ),
                            ),


                            // GAP
                            SizedBox(
                              height: 30,
                            ),

                            // TICKET BOX MULTILINE BODY
                            // TODO
                            Text('Message', style: TextStyle( fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                                color: Colors.black,
                                fontSize: 15)),
                            TextFormField(
                              keyboardType: TextInputType.multiline,
                              controller:ticketBoxController ,
                              maxLines: 10,
                              minLines: 4,
                              scrollPhysics: const ClampingScrollPhysics(),
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Color.fromRGBO(85, 85, 85, 1),
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Color.fromRGBO(242, 242, 242, 1),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                    borderSide: BorderSide.none,
                                  ),
                                  hintText: 'Please describe the issue in details',
                                  hintStyle: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: Color.fromRGBO(85, 85, 85, 1),
                                    fontWeight: FontWeight.w500,
                                  )),
                            ),

                            // GAP
                            SizedBox(
                              height: 30,
                            ),

                            // ATTACHMENT TEXT
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 5.0),
                                  child: Text(
                                    "Attachments ",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 5.0),
                                  child: Text(
                                    "(Only 4 Attachment allowed OPTIONAL)",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),

                            // GAP
                            SizedBox(
                              height: 10,
                            ),

                            // ATTACHMENTS LIST
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: fileNameList.length,
                                physics: ClampingScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            border: Border.all(color: Colors.black),
                                            borderRadius: BorderRadius.circular(8.0)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                // CHOOSE FILE BUTTON
                                                GestureDetector(
                                                  child: Container(
                                                    padding: EdgeInsets.all(3),
                                                    decoration: BoxDecoration(
                                                        color: Colors.grey,
                                                        border: Border.all(
                                                            color: Colors.black)),
                                                    width: 90,
                                                    child: Center(
                                                        child: Text("Choose File")),
                                                  ),
                                                  onTap: () {
                                                    dialogPopUp(index);
                                                  },
                                                ),

                                                // DISPLAY FILE NAME
                                                Container(
                                                  margin:EdgeInsets.only(left:5),
                                                  padding: EdgeInsets.all(2),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                  ),
                                                  width: 150,
                                                  child: Text(fileNameList[index],
                                                      overflow:
                                                          TextOverflow.ellipsis),
                                                ),
                                              ],
                                            ),
                                            // ADD OR REMOVE ATTACHMENTS
                                            Row(
                                              children: [
                                                // ADD BUTTON
                                                index != 3
                                                    && index == fileNameList.length - 1
                                                    ? GestureDetector(
                                                        child: Container(
                                                            //margin: EdgeInsets.only(left: 5, right: 5),
                                                            padding:
                                                                EdgeInsets.all(2),
                                                            decoration: BoxDecoration(
                                                              color: Colors.green,
                                                            ),
                                                            child: Icon(
                                                              Icons.add,
                                                              color: Colors.white,
                                                            )),
                                                        onTap: () {
                                                          if (xFileList.length >
                                                              index) {
                                                            fileNameList.add(
                                                                "No File Chosen");
                                                          } else {
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                SnackBar(content: Text('Select attachment')
                                                                )
                                                            );
                                                          }
                                                          setState(() {});
                                                        },
                                                      )
                                                    : Container(),

                                                // GAP
                                                SizedBox(
                                                  width: 5,
                                                ),

                                                // REMOVE BUTTON
                                                index != 0
                                                    ? GestureDetector(
                                                        child: Container(
                                                            //margin: EdgeInsets.only(left: 5, right: 5),
                                                            padding:
                                                                EdgeInsets.all(2),
                                                            decoration: BoxDecoration(
                                                              color: Colors.red,
                                                            ),
                                                            child: Icon(
                                                              Icons.horizontal_rule,
                                                              color: Colors.white,
                                                            )),
                                                        onTap: () {
                                                          fileNameList
                                                              .removeAt(index);
                                                          if (xFileList.length >
                                                              index) {
                                                            xFileList.removeAt(index);
                                                          }
                                                          setState(() {});
                                                        },
                                                      )
                                                    : Container(),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      )
                                    ],
                                  );
                                }),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 15,right: 15,bottom: 15),
                    child: TextButton(
                      onPressed: () {
                        print("filess   $xFileList");
                        if(subjectController.text.isEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Please Enter Subject')
                              )
                          );
                        }else if(selectedValue?.isEmpty ?? true) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Please Select Priority')
                              )
                          );
                        }else if(ticketBoxController.text.isEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Please Enter Message')
                              )
                          );
                        }else{
                          if(selectedValue == 'Low'){
                            priority = '1';
                          }else if(selectedValue == 'Medium'){
                            priority = '2';
                          }else{
                            priority = '3';
                          }
                          createNewTicket(id, subjectController.text.trim(),
                              '8', priority??'', '5', ticketBoxController.text.trim(), '8',xFileList);
                        }
                      },
                      child: Text(
                        'Raise Ticket',
                        style: TextStyle( fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                          color: Colors.white,
                          fontSize: 15),
                      ),
                      style: TextButton.styleFrom(
                          minimumSize: Size(300, 45),
                          //shadowColor: enableColor.withOpacity(0.3),
                          //elevation: 14,
                          padding: EdgeInsets.all(10),
                          backgroundColor: Color(0xff4CAF50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          )),
                    ),
                  )
                ],
              ),
            )));
  }

  createNewTicket( String id,
      String subject,
      String department,
      String priority,
      String service,
      String message,
      String userid,
      List<File>filess
      ) async{
     CoolAlert.show(
        widget: WillPopScope(child: Container(), onWillPop: ()=>Future.value(false)),
        barrierDismissible: false,
        context: context,
        type: CoolAlertType.loading,
        text: 'Loading Data'
    );
    var response = await FormServices.createNewTicket(id, subject, department, priority,
        service, message, userid, filess);
    var responseResult ;
    var jsonString, jsonMap;
    var responseMessage, responseLocation;
    if(response == null){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Server Problem")
          )
      );
    }else{
      if (response.statusCode == 200) {
        jsonString = response.body;
        jsonMap = json.decode(jsonString);
        Get.back(result: true);
      }
      responseResult = jsonMap['success'];
      responseMessage = jsonMap['message'];
      if(responseResult == 'true'){
        Get.back(result: true);
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(responseMessage)
            )
        );
        Get.back(result: true);
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(responseMessage)
            )
        );
        Get.back(result: true);
      }


    }
  }

  Future<String> fetchPath() async {
    // String path = await ExtStorage.getExternalStoragePublicDirectory(
    //     ExtStorage.DIRECTORY_PICTURES);
    Directory? path = await getExternalStorageDirectory();
    return path?.path ??"";
    // return path;
  }

  void dialogPopUp(int index) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "Choose..",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              ListTile(
                title: Text(
                  "Camera",
                  style: TextStyle(color: Colors.black, fontSize: 17.0),
                ),
                onTap: () {
                  pickImageFromCamera(index);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text(
                  "Gallery",
                  style: TextStyle(color: Colors.black, fontSize: 17.0),
                ),
                onTap: () {
                  pickImageFromGallery(index);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text(
                  "Documents",
                  style: TextStyle(color: Colors.black, fontSize: 17.0),
                ),
                onTap: () {
                  pickPdfFromStorage(index);
                  // pickImageFromGallery(index);
                  Navigator.pop(context);
                },
              ),
            ],
          );
        });
  }

  Future pickImageFromCamera(int index) async {
    XFile? cameraFile = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 50);

    String path = await fetchPath();

    if (cameraFile != null) {
      File file = File(cameraFile.path);
      setState(() {
        _cropImage(file, index, path);
      });
    }
  }

  void pickImageFromGallery(int index) async {
    XFile ?cameraFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 70);
    String path = await fetchPath();

    if (cameraFile != null) {
      File file = File(cameraFile.path);
      setState(() {
        _cropImage(file, index, path);
      });
    }
  }

  void pickPdfFromStorage(int index) async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);

    if (result != null) {
      File file = File(result.files.single.path??"");
      fileNameList[index] = file.path.split("/").last;
      if(xFileList.length > index){
        xFileList[index] = file;
      }else{
        xFileList.add(file);
      }
      setState((){});
      //checkSize(file, result);
    }
  }

  Future<void> _cropImage(File file, int index, String path) async {
    ImageCropper _imageCropper = new ImageCropper();
    CroppedFile? croppedFile = await _imageCropper.cropImage(
        sourcePath: file.path.isEmpty ? "" : file.path, // Ensure valid path

      maxWidth: 1080, // Optional: Limit resolution
      maxHeight: 1080, // Optional: Limit resolution
      aspectRatio: defaultTargetPlatform == TargetPlatform.iOS
          ? CropAspectRatio(ratioX: 1, ratioY: 1) // ✅ Required for iOS
          : null,
      compressFormat: ImageCompressFormat.jpg, // ✅ Latest parameter format
      compressQuality: 90, // Adjust quality
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Cropper',
          toolbarColor: Color(0xff4CAF50),
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Cropper',
        ),
      ],);

    if (croppedFile != null) {
      File finalFile = File(croppedFile.path);

      setState(() {
        File f = File(finalFile.path);
        fileNameList[index] = f.path.split("/").last;
        if(xFileList.length > index){
          xFileList[index] = f;
        }else{
          xFileList.add(f);
        }
      });
    }
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "Raise Ticket",
        style: TextStyle(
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
        ),
      ),
    );
  }
}
