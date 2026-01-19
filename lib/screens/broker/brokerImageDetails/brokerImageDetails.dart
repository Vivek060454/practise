import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wellness1/model/image_model.dart';
import 'package:wellness1/model/offline_broker_location.dart';
import 'package:wellness1/screens/broker/brokerHome/brokerHome.dart';
import 'package:wellness1/screens/broker/brokerPdfDetails/brokerPdfDetails.dart';

class BrokerImageDetails extends StatefulWidget {
  const BrokerImageDetails({Key? key}) : super(key: key);
  static String routeName = "/brokerImageDetails";

  @override
  _BrokerImageDetailsState createState() => _BrokerImageDetailsState();
}

class _BrokerImageDetailsState extends State<BrokerImageDetails> {
  File? imageFile;
  List<String> imageFilePath = [];
  List<File?> imageFileList = List.filled(6, null); // Allows null values

  List<File> finalList = [];
  List<String> imageContent = [];
  final picker = ImagePicker();
  List<ImageModel> imageModelList = [];
  String cameFrom = Get.arguments[0]??"";
  OfflineBrokerLocationModel offlineBrokerLocationModel = Get.arguments[1]??OfflineBrokerLocationModel();
  String form1Response = Get.arguments[2]??"";
  List<File> horizontalList = [];
  List<String> horizontalContent = [];

  @override
  void initState() {
    imageContent.add("Outside Front View");
    imageContent.add("Outside Long View");
    imageContent.add("Outside Left View");
    imageContent.add("Outside Right View");
    imageContent.add("Inside View");
    imageContent.add("Add Extra View");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: _onBackPressed,
        child: Scaffold(
          appBar: buildAppBar(),
          body: Container(
            width: MediaQuery.of(context).size.width * 1,
            height: MediaQuery.of(context).size.height * 1,
            // decoration: boxDecoration(0.0),
            child: SingleChildScrollView(child: buildWidget()),
          ),
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: Text(
        "Add Image",
        style: TextStyle(
          /*shadows: [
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
      backgroundColor: Color(0xff4CAF50),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: InkWell(
            onTap: () {
              validateImage();
            },
            child: Icon(
              Icons.check,
              color: Colors.white,
              size: 30.0,
            ),
          ),
        )
      ],
    );
  }

  validateImage() {
    if (imageModelList.length >= 4) {
      for (int i = 0; i < imageFileList.length; i++) {
        if (imageFileList[i] != null) {
          finalList.add(imageFileList[i]??File("path"));
        }
      }
      for (int i = 0; i < horizontalList.length; i++) {
        finalList.add(horizontalList[i]);
      }
      print(jsonEncode(imageModelList));
      offlineBrokerLocationModel.l_photo = jsonEncode(imageModelList);
      Get.to(BrokerPdfDetails(), arguments: [
        "Broker",
        offlineBrokerLocationModel,
        form1Response,
        finalList,
        imageModelList,
        null,
        null
      ]);
    } else {
      var snackBar = SnackBar(
        duration: Duration(seconds: 2),
        content: Text("Please fill first four pictures to proceed!"),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Widget buildWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        GridView.count(
          shrinkWrap: true,
          physics: ClampingScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          padding: EdgeInsets.only(left: 20.0, top: 20.0, right: 20.0),
          children: List.generate(6, (index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () {
                    if (imageFileList[index] == null) {
                      if (index == 5) {
                        dialogPopUp(index + horizontalList.length);
                      } else {
                        dialogPopUp(index);
                      }
                    } else {
                      deleteDialogPopUp(index);
                    }
                    setState(() {});
                  },
                  child: Container(
                      width: 200.0,
                      height: 120.0,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                          color: Color(0xFFFDFDFD),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 10.0,
                                spreadRadius: 2.0)
                          ]),

                      // decoration: containerDecoration(),
                      child: imageFileList[index] == null
                          ? Center(
                              child: Icon(
                                Icons.add,
                                size: 50.0,
                              ),
                            )
                          : Image.file(
                              imageFileList[index]??File("path"),
                              width: 150.0,
                              height: 150.0,
                              fit: BoxFit.fill,
                            )),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "${imageContent[index]}",
                  style: TextStyle(color: Colors.black),
                ),
              ],
            );
          }),
        ),
        SizedBox(
          height: 15.0,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Container(
            height: 200,
            child: ListView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: horizontalList.length,
                itemBuilder: (context, i) {
                  return Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                              height: 150,
                              width: 150,
                              child: GestureDetector(
                                onTap: (){
                                  
                                },
                                child: Image.file(
                                  horizontalList[i],
                                  width: 150.0,
                                  height: 150.0,
                                  fit: BoxFit.fill,
                                ),
                              )),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "${horizontalContent[i]}",
                            style:
                                TextStyle(color: Colors.black, fontSize: 17.0),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 20,
                      )
                    ],
                  );
                }),
          ),
        )
      ],
    );
  }

  Future<String> fetchPath() async {
    // String path = await ExtStorage.getExternalStoragePublicDirectory(
    //     ExtStorage.DIRECTORY_PICTURES);
    Directory? path =  await getExternalStorageDirectory();
    return path?.path??"";
    // return path;
  }

  void deleteDialogPopUp(int index) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "Delete ?",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              ListTile(
                title: Text(
                  "Click here to remove the picture",
                  style: TextStyle(color: Colors.black, fontSize: 17.0),
                ),
                onTap: () {
                  Get.back();
                  setState(() {
                    for (ImageModel model in imageModelList) {
                      if (model.imageType == imageContent[index]) {
                        imageModelList.remove(model);
                        imageFileList[index] = null;
                        setState(() {

                        });
                      }

                    }
                  });
                  setState(() {

                  });
                },
              ),
            ],
          );
        });
  }

  _displayRemarkDialog(BuildContext context, File f, int index) async {
    return showDialog(
        context: context,
        builder: (context) {
          TextEditingController remarkController = TextEditingController();
          return AlertDialog(
            title: Text('Add Remark'),
            content: Container(
                width: 300,
                child: TextField(
                    controller: remarkController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                        labelText: 'Remark', border: OutlineInputBorder()))),
            actions: <Widget>[
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                  child: new Text('Cancel'),
                  onPressed: () {
                    Get.back();
                  }),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),

                  child: new Text('Submit'),
                  onPressed: () {
                    if (remarkController.text == "") {
                      var snackBar = SnackBar(
                        content: Text("Please enter a remark"),
                        duration: Duration(seconds: 2),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    } else {
                      setState(() {
                        horizontalContent.add(remarkController.text);
                        horizontalList.add(f);
                        ImageModel imageModel = ImageModel(imageName: "Wellness-${DateTime.now().millisecondsSinceEpoch}.jpg",imageType: horizontalContent[index - 5]);
                        // imageModel.setImageName =
                        //     "Wellness-${DateTime.now().millisecondsSinceEpoch}.jpg";
                        // imageModel.setImageType = horizontalContent[index - 5];
                        imageModelList.add(imageModel);
                        Get.back();
                      });
                    }
                  })
            ],
          );
        });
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
        imageFile = file;
        _cropImage(imageFile??File("path"), index, path);
      });
    }
  }

  void pickImageFromGallery(int index) async {
    XFile? cameraFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 70);
    String path = await fetchPath();

    if (cameraFile != null) {
      File file = File(cameraFile.path);
      setState(() {
        imageFile = file;
        _cropImage(imageFile?? File("path"), index, path);
      });
    }
  }

  ImageCropper _imageCropper = new ImageCropper();

  Future<void> _cropImage(File file, int index, String path) async {
    // Handle nullable file path correctly
    CroppedFile? croppedFile = await _imageCropper.cropImage(
      sourcePath: file.path.isEmpty ? "" : file.path, // Ensure valid path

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
      ],
    );

    if (croppedFile != null) {
      // Convert CroppedFile to File
      File f = File(croppedFile.path);

      setState(() {
        if (index > 4) {
          print(index);
          _displayRemarkDialog(context, f, index); // Custom method for dialog
        } else {
          imageFileList[index] = f;
          ImageModel imageModel = ImageModel();
          imageModel.imageName = "Wellness-${DateTime.now().millisecondsSinceEpoch}.jpg"; // Using public fields
          imageModel.imageType = imageContent[index]; // Assuming imageContent is defined
          imageModelList.add(imageModel); // Assuming imageModelList is defined
        }

        imageFile = f; // Assuming imageFile is a global variable or part of state
        print(f);
      });
    }
  }

  Future<bool> _onBackPressed() async {
    bool shouldNavigate = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Back'),
        content: Text("All data will be lost and you will be directed to Home Page"),
        actions: <Widget>[
          ElevatedButton(
            child: Text('Go to Home'),
            onPressed: () {
              Navigator.of(context).pop(true); // Return true to navigate to Home
              Get.offAll(BrokerHome());
            },
          ),
          ElevatedButton(
            child: Text('Cancel'),
            onPressed: () {
              Navigator.of(context).pop(false); // Return false to cancel action
              Get.back();
            },
          ),
        ],
      ),
    );

    return shouldNavigate ?? false; // If the dialog returns null, default to false
  }


}
