import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
class HomeController extends GetxController {
  final ImagePicker imagePicker = ImagePicker();

  RxInt buttonPressed = 0.obs;
  RxString imagePath = "".obs;
  RxBool photoUpload = false.obs;
  Rx<File?> imageFile = Rx<File?>(null);
  RxList<ImageLabel> labels =<ImageLabel>[].obs;
  RxBool imageLabelChecking = false.obs;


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


  Future<void> getLable(File image) async {
    imageLabelChecking.value = true;

    try {
      final InputImage inputImage =
      InputImage.fromFilePath(image.path);

      final ImageLabeler imageLabeler = ImageLabeler(
        options: ImageLabelerOptions(),
      );

      final List<ImageLabel> result =
      await imageLabeler.processImage(inputImage);

      labels.value = result;

      await imageLabeler.close();

      imageLabelChecking.value = false;
    } catch (e) {
      debugPrint("Labeling error: $e");
      imageLabelChecking.value = false;
    }
  }


}