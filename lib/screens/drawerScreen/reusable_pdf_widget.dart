import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class ReusablePDFViewer extends StatefulWidget {
  final String? pdfAssetPath;
  final String? localPdfPath;
  const ReusablePDFViewer({Key? key, this.pdfAssetPath, this.localPdfPath}) : super(key: key);

  @override
  _ReusablePDFViewerState createState() => _ReusablePDFViewerState();
}

class _ReusablePDFViewerState extends State<ReusablePDFViewer> {
  bool _isLoading = true;
  int _pages = 0;
  int _currentPage = 0;
  String? _pdfPath;

  @override
  void initState() {
    super.initState();
    _loadPdfFromAssets();
  }

  Future<void> _loadPdfFromAssets() async {
    final ByteData data = await rootBundle.load(widget.pdfAssetPath??'');
    final Uint8List bytes = data.buffer.asUint8List();
    final String tempDir = (await getTemporaryDirectory()).path;
    final File file = File('$tempDir/${widget.pdfAssetPath?.split('/').last}');
    await file.writeAsBytes(bytes);
    setState(() {
      _pdfPath = file.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        _pdfPath != null || widget.localPdfPath != null
            ? PDFView(
                filePath: _pdfPath ?? widget.localPdfPath,
                onError: (error) {
                  print(error);
                },
                onPageChanged: (int? page, int? total) {
                  setState(() {
                    _currentPage = page??0;
                    _pages = total??0;
                  });
                },
                onViewCreated: (PDFViewController pdfViewController) {
                  setState(() {
                    _isLoading = false;
                  });
                },
              )
            : Center(child: CircularProgressIndicator()),
      ],
    );
  }
}
