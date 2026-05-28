import 'dart:io';

import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  PermissionService._();

  static Future<bool> requestGalleryPermission() async {
    if (Platform.isAndroid) {
      if (await Permission.photos.isGranted) {
        return true;
      }

      final status = await Permission.photos.request();

      return status.isGranted;
    }

    if (Platform.isIOS) {
      final status = await Permission.photos.request();

      return status.isGranted;
    }

    return false;
  }

  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();

    return status.isGranted;
  }

  static Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();

      return status.isGranted;
    }

    return false;
  }

  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
