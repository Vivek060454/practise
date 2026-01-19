import 'dart:io';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

import 'package:wellness1/screens/drawerScreen/reusable_pdf_widget.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class AgreementPdfScreen extends StatefulWidget {
  @override
  _AgreementPdfScreenState createState() => _AgreementPdfScreenState();
}

class _AgreementPdfScreenState extends State<AgreementPdfScreen> {
  String pathPDF = "";
  // PdfViewerController _pdfViewerController;
  String pdfLink = Get.arguments[0]??"";
  String appbarTitle = Get.arguments[1]??"";
  String shareLink = Get.arguments[2]??"";

  @override
  void initState() {
    // _pdfViewerController = PdfViewerController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print('pdf link - agreement page : $pdfLink');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff4CAF50),
        title: Text(
          appbarTitle,
          style: TextStyle(fontSize: 14),
        ),
        actions: [
          GestureDetector(
              onTap: () {
                share();
              },
              child: Icon(Icons.share_outlined)),
          GestureDetector(
              onTap: () async {
                CoolAlert.show(
                    widget: WillPopScope(child: Container(), onWillPop: () => Future.value(false)),
                    barrierDismissible: false,
                    context: context,
                    type: CoolAlertType.loading,
                    text: 'Downloading Please Wait.....');
                Map<Permission, PermissionStatus> statuses = await [
                  Permission.storage,
                  //add more permission to request here.
                ].request();

                if (statuses[Permission.storage]?.isGranted ?? false) {
                  // Get the external storage directory using path_provider
                  final directory = await getExternalStorageDirectory();

                  if (directory != null) {
                    // Define the save path for the file
                    String saveName = "$appbarTitle.pdf";
                    String savePath = '${directory.path}/$saveName';
                    print("Saving file to: $savePath");

                    try {
                      // Make the HTTP request to download the file
                      var response = await http.get(Uri.parse(shareLink));

                      if (response.statusCode == 200) {
                        // Save the file to the specified path
                        File saveFile = File(savePath);
                        await saveFile.writeAsBytes(response.bodyBytes);

                        // Show a snack bar with success message
                        var snackBar = SnackBar(
                          content: Text("File is saved to download folder."),
                          duration: Duration(seconds: 2),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);

                        Get.back(); // Close the loading dialog
                        print("File is saved to download folder.");
                      } else {
                        print("Download failed with status code: ${response.statusCode}");
                      }
                    } catch (e) {
                      print("Download failed: $e");
                    }
                  }
                } else {
                  // If permission is not granted, show a message
                  print("No permission to read and write.");
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 16),
                child: Icon(Icons.download_rounded),
              ))
        ],
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        child: ReusablePDFViewer(
          pdfAssetPath: pdfLink,
        ),
        // child: SfPdfViewer.asset(
        //   pdfLink,
        //   controller: _pdfViewerController,
        // ),
      ),
    );
  }


  Future<void> share() async {
    final String title = 'Wellness Forever';
    final String text = appbarTitle;
    final String link = shareLink;

    // Combine text and link for sharing
    final String content = '$text\n$link';

    await Share.share(content, subject: title);
  }

}
