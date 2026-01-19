import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wellness1/model/heat_map_model.dart';
import 'package:wellness1/services/form1services.dart';

class HeatMapScreen extends StatefulWidget {
  @override
  _HeatMap createState() => _HeatMap();
}

class _HeatMap extends State<HeatMapScreen> {
  String pdfString = "";
  String imageString = "";
  File? pdfFile;
  File ?imageFile;
  List<String> imageFileList = [];
  List<HeatMapModel> heatMapModelList = [];
  List<File> fileList = [];
  String ldId = Get.arguments[0]??"";

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
          appBar: buildAppBar(context),
          body: Container(
            height: MediaQuery.of(context).size.height * 1,
            width: MediaQuery.of(context).size.width * 1,
            // decoration: boxDecoration(0.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                buildGridView(),
                SizedBox(height: 10),
                buildView(),
              ],
            ),
          )),
    );
  }

  Widget buildGridView() {
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: GridView.builder(
            shrinkWrap: true,
            physics: ClampingScrollPhysics(),
            itemCount: imageFileList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            // padding: EdgeInsets.all(16),
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return Container(
                height: 50,
                child: Column(
                  children: [
                    Icon(
                      Icons.picture_as_pdf,
                      size: 90.0,
                      color: Colors.red,
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Center(
                      child: Text(
                        "${imageFileList[index]}",
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildView() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 4.0,
          ),
          Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(15.0)),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFABABAB).withOpacity(0.7),
                  blurRadius: 4.0,
                  spreadRadius: 3.0,
                ),
              ],
            ),
            child: ListTile(
              onTap: () {
                checkCamera();
              },
              leading: Icon(
                Icons.camera,
                size: 35,
                color: Colors.greenAccent,
              ),
              title: Center(
                  child: Text(
                "Click Photo",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 18.0,
                ),
              )),
            ),
          ),
          // Divider(
          //   color: Colors.black,
          //   thickness: 3.0,
          // ),
          SizedBox(
            height: 4.0,
          ),
          Container(
            margin: EdgeInsets.only(left: 10, right: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(15.0)),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFABABAB).withOpacity(0.7),
                  blurRadius: 4.0,
                  spreadRadius: 3.0,
                ),
              ],
            ),
            child: ListTile(
              onTap: () {
                checkGallery();
              },
              leading: Icon(
                Icons.account_box_outlined,
                size: 35,
                color: Colors.greenAccent,
              ),
              title: Center(
                  child: Text(
                "Select Photo From Gallery",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 18.0,
                ),
              )),
            ),
          ),
          // Divider(
          //   color: Colors.black,
          //   thickness: 3.0,
          // ),
          SizedBox(
            height: 4.0,
          ),
          Container(
            margin: EdgeInsets.only(left: 10, right: 10, bottom: 20, top: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(15.0)),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFABABAB).withOpacity(0.7),
                  blurRadius: 4.0,
                  spreadRadius: 3.0,
                ),
              ],
            ),
            child: ListTile(
              onTap: () {
                checkPdf();
              },
              leading: Icon(Icons.picture_as_pdf,
                  size: 35, color: Colors.greenAccent),
              title: Center(
                  child: Text(
                "Select Pdf",
                style: TextStyle(
                  shadows: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        blurRadius: 10.0,
                        spreadRadius: 2.0)
                  ],
                  color: Colors.black,
                  fontFamily: "Sofia",
                  fontWeight: FontWeight.w600,
                  fontSize: 18.0,
                ),
              )),
            ),
          ),
          // Divider(
          //   color: Colors.black,
          //   thickness: 3.0,
          // ),
        ],
      ),
    );
  }

  buildUpperView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: SingleChildScrollView(
        child: GridView.builder(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          itemCount: imageFileList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            //childAspectRatio: 0.618
          ),
          // padding: EdgeInsets.all(16),
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return Container(
              height: 50,
              child: Column(
                children: [
                  Icon(
                    Icons.picture_as_pdf,
                    size: 100.0,
                    color: Colors.red,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    imageFileList[index].toString(),
                    style: TextStyle(fontSize: 18),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  checkGallery() {
    if (imageFileList.length < 4) {
      pickImageFromGallery();
    } else {
      var snackBar = SnackBar(
        content: Text("Only 4 files allowed"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(this.context).showSnackBar(snackBar);
    }
  }

  checkCamera() {
    if (imageFileList.length < 4) {
      pickImageFromCamera();
    } else {
      var snackBar = SnackBar(
        content: Text("Only 4 files allowed"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(this.context).showSnackBar(snackBar);
    }
  }

  checkPdf() {
    if (imageFileList.length < 4) {
      pickPdfFromStorage();
    } else {
      var snackBar = SnackBar(
        content: Text("Only 4 files allowed"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(this.context).showSnackBar(snackBar);
    }
  }

  buildDownView(BuildContext context) {
    return Column(
      children: [
        Divider(
          height: 30,
          color: Colors.black,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 20.0),
          child: GestureDetector(
            onTap: () {
              //checkCamera(context);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.camera_alt,
                  size: 30.0,
                  color: Colors.red,
                ),
                Spacer(),
                Text(
                  'Click Photo',
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w500,
                    fontSize: 20.0,
                  ),
                )
              ],
            ),
          ),
        ),
        Divider(height: 30, color: Colors.black),
        Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 20.0),
          child: GestureDetector(
            onTap: () {
              //checkGallery(context);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.photo_library,
                  size: 30.0,
                  color: Colors.red,
                ),
                Spacer(),
                Text(
                  'Select From Gallery',
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w500,
                    fontSize: 18.0,
                  ),
                )
              ],
            ),
          ),
        ),
        Divider(height: 30, color: Colors.black),
        Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 20.0),
          child: GestureDetector(
            onTap: () {
              //pickPdfFromStorage();
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.picture_as_pdf,
                  size: 30.0,
                  color: Colors.red,
                ),
                Spacer(),
                Text(
                  'Select PDF',
                  style: TextStyle(
                    shadows: [
                      BoxShadow(
                          color: Colors.white.withOpacity(0.7),
                          blurRadius: 10.0,
                          spreadRadius: 2.0)
                    ],
                    color: Colors.black,
                    fontFamily: "Sofia",
                    fontWeight: FontWeight.w600,
                    fontSize: 18.0,
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff4CAF50),
      title: Text(
        "Heat Map",
        style: TextStyle(
         /* shadows: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 10.0,
                spreadRadius: 2.0)
          ],*/
          color: Colors.white,
          fontFamily: "Sofia",
          fontWeight: FontWeight.w500,
          fontSize: 18.0,
        ),
      ),
      actions: [
        IconButton(
            onPressed: () {
              if (heatMapModelList.length == 0) {
                var snackBar = SnackBar(
                    content: Text("Please select at least one file"),
                    duration: Duration(seconds: 2));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                sendDataToServer();
              }
            },
            icon: Icon(Icons.send))
      ],
    );
  }

  void pickPdfFromStorage() async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);

    if (result != null) {
      File file = File(result.files.single.path??'');
      int results = await file.length();
      if (results > 10 * 1000 * 1000) {
        var snackBar = SnackBar(
          content: Text("Size Limit Exceeded"),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(this.context).showSnackBar(snackBar);
      } else {
        pdfFile = file;
        pdfString = basename(file.path);
        imageFileList.add(pdfString);
        String path = pdfFile?.absolute.path??'';
        HeatMapModel heatMapModel = new HeatMapModel(fileName: pdfFile?.path.split('/').last??"",filePath: path,fileType:"pfff"  );
        // heatMapModel.setFileName = pdfFile.path.split('/').last;
        // heatMapModel.setFilePath = path;
        // heatMapModel.setFileType = "pfff";
        heatMapModelList.add(heatMapModel);
      }
      setState(() {});
    }
  }

  Future pickImageFromCamera() async {
    XFile? cameraFile = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 50);

    if (cameraFile != null) {
      File file = File(cameraFile.path);
      setState(() {
        imageFile = file;
        _cropImage(imageFile??File("path"), "Camera");
      });
    }
  }

  void pickImageFromGallery() async {
    XFile? cameraFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 70);

    if (cameraFile != null) {
      File file = File(cameraFile.path);
      setState(() {
        imageFile = file;
        _cropImage(imageFile??File("path"), "Gallery");
      });
    }
  }

  ImageCropper _imageCropper = new ImageCropper();
  Future<void> _cropImage(File file, String type) async {
    CroppedFile? croppedFile = await _imageCropper.cropImage(
        sourcePath: file.path,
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

      imageFile = finalFile;
      File f = File(file.path);
      HeatMapModel model = HeatMapModel(fileName:  "Wellness-${DateTime.now().millisecondsSinceEpoch}.jpg",filePath: f.path,fileType: type);
      // model.setFileName =
      //     "Wellness-${DateTime.now().millisecondsSinceEpoch}.jpg";
      // model.setFilePath = f.path;
      // model.setFileType = type;
      heatMapModelList.add(model);
      imageString = imageFile?.uri.path.split('_').last??"";
      imageFileList.add(imageString);
      print(imageString);
      // File dir = new File(await ExtStorage.getExternalStoragePublicDirectory(
      //         ExtStorage.DIRECTORY_PICTURES) +
      //     "/.wellness/compressed" +
      //     "/$pdfString");
      // fileList.add(dir);

      List<Directory>? path =  await getExternalStorageDirectories(type: StorageDirectory.pictures);
      File dirs = new File((path?[0].path ??"")+ "/.wellness/compressed" +
          "/$pdfString");
      fileList.add(dirs);
      print(path?[0].path);
      // return path[0].path;

      setState(() {});
    }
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
                                'Sending Data to Server',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text(
                              'Please Wait...',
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

  void sendDataToServer() async {
    buildDialog(this.context);
    var response = await FormServices.updateHeatMap(heatMapModelList, ldId);
    Get.back();
    if (response.statusCode == 200) {
      print(response.body);
      var snackBar = SnackBar(
        content: Text("Successfully Updated"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(this.context).showSnackBar(snackBar);
      Get.back(result: true);
    } else {
      var snackBar = SnackBar(
        content: Text("Something went wrong"),
        duration: Duration(seconds: 2),
      );
      ScaffoldMessenger.of(this.context).showSnackBar(snackBar);
      Get.back(result: false);
    }
  }

  Future<bool> _onBackPressed() async {
    bool shouldNavigate= await showDialog(
        context: this.context,
        builder: (context) => AlertDialog(
                title: Text('Back'),
                content: Text("All data will be lost"),
                actions: <Widget>[
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Go to Dashboard'),
                      onPressed: () {
                        Get.back(result: true);
                        Get.back(result: false);
                      }),
                  // ignore: deprecated_member_use
                  ElevatedButton(
                      child: Text('Cancel'), onPressed: () => Get.back())
                ]));
    return shouldNavigate?? false;
  }
}
