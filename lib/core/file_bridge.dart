import 'package:flutter/services.dart';

/// File share / pick ka native pul (MainActivity.kt me hai) —
/// koi naya plugin nahi, isliye APK ka size nahi badhta aur
/// INTERNET permission ki bhi zaroorat nahi.
class FileBridge {
  static const _ch = MethodChannel('raasta/files');

  /// Phone ke share sheet se file bhejo (WhatsApp/Drive/Files me save).
  static Future<void> shareFile(String path, {String text = ''}) async {
    await _ch.invokeMethod('shareFile', {'path': path, 'text': text});
  }

  /// User se ek file chuno; chuni file ki cache-copy ka path milega,
  /// radd karne par null.
  static Future<String?> pickFile() async {
    return _ch.invokeMethod<String>('pickFile');
  }
}
