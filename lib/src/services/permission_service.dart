import 'package:flutter/services.dart';
import 'package:get/get.dart';

class PermissionService extends GetxController {
  static const platform = MethodChannel('com.myflyn.app/permissions');

  Future<bool> requestCameraPermission() async {
    try {
      final bool result = await platform.invokeMethod(
        'requestCameraPermission',
      );
      if (!result) {
        Get.snackbar(
          'Permission Required',
          'Camera permission is required for this feature',
        );
      }
      return result;
    } on PlatformException catch (e) {
      Get.snackbar('Error', e.message ?? 'Failed to request permission');
      return false;
    }
  }
}
