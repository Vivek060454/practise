import 'dart:io';

import 'package:video_compress/video_compress.dart';

class VideoCompressApi {
  static Future<MediaInfo> compressVideo(File file) async {
    try {
      await VideoCompress.setLogLevel(0);
      final mediaInfo = await VideoCompress.compressVideo(
        file.path,
        quality: VideoQuality.LowQuality,
        includeAudio: true,
        deleteOrigin: false,
      );
      if (mediaInfo != null) {
        return mediaInfo; // Return the result if not null
      } else {
        // If compressVideo returns null, throw an exception or return a default value
        throw Exception('Video compression failed');
      }
    } catch (e) {
      // Handle any errors during compression
      // print('Compression failed: $e');
      throw Exception('Compression failed: $e');
    }
  }
}
