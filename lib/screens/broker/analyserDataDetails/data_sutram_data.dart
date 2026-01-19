import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DataSutramData extends StatefulWidget {
  const DataSutramData({super.key});

  @override
  State<DataSutramData> createState() => _DataSutramDataState();
}

class _DataSutramDataState extends State<DataSutramData> {
  String? url, lat, log, resultUrl;
  late WebViewController _controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // Initialize the WebView plugin.
    // if (Platform.isAndroid) {
    //   WebView.platform = SurfaceAndroidWebView(); // Use SurfaceAndroidWebView for Android.
    // }
    // Initialize WebView
    _initializeWebView();
  }

  void _initializeWebView() async {
    // Initialize the WebViewController
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted) // Enable JavaScript
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // print("Loading progress: $progress%");
          },
          onPageStarted: (String url) {
            // print("Page started loading: $url");
            setState(() {
              isLoading = true; // Show loading spinner
            });
          },
          onPageFinished: (url) async {
            // print("Page finished loading: $url");
            setState(() {
              isLoading = false; // Hide loading spinner once page is loaded
            });
          },
          onHttpError: (HttpResponseError error) {
            // print("HTTP Error: ${error.statusCode}");
          },
          onWebResourceError: (WebResourceError error) {
            // print('WebResourceError: ${error.description}');
          },
        ),
      );
    // Once controller is ready, load the URL
    lat = "lat=" + Get.arguments[0];
    log = "&lng=" + Get.arguments[1];
    url = "https://wellness-uat.kanishkatech.com/wellness/pie_chart_124113ARGX563.php?";
    resultUrl = url ?? "" + (lat ?? "") + (log ?? "");
    // print(resultUrl);

    _controller.loadRequest(Uri.parse(resultUrl!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff4CAF50),
        title: Text(
          "WF Lead App",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Sofia",
            fontWeight: FontWeight.w600,
            fontSize: 19.0,
          ),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(
            controller: _controller, // Use the controller for WebViewWidget
          ),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(
                color: Colors.black,
              ),
            ),
        ],
      ),
    );
  }
}
