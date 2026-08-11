import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class HomeController extends GetxController {
  final ImagePicker imagePicker = ImagePicker();

  RxInt buttonPressed = 0.obs;
  RxString imagePath = "".obs;
  RxBool photoUpload = false.obs;
  Rx<File?> imageFile = Rx<File?>(null);

  Future<void> getImageByCamera(ImageSource source) async {
    try {
      final XFile? image = await imagePicker.pickImage(
        source: source,
      );

      if (image != null) {
        imageFile.value = File(image.path);
      }
    } catch (e) {
      debugPrint("Camera error: $e");
    }
  }
}