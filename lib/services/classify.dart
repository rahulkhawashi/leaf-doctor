import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite/tflite.dart';
import 'package:plant_disease_detector/services/web_classifier.dart';

class Classifier {
  late dynamic imageFile;
  late List outputs;
  late WebClassifier webClassifier;

  Classifier() {
    if (kIsWeb) {
      webClassifier = WebClassifier();
    }
  }

  Future<List?> getDisease(ImageSource imageSource) async {
    var image = await ImagePicker().pickImage(source: imageSource);

    if (image == null) {
      return null;
    }

    if (kIsWeb) {
      // Web implementation using TensorFlow.js
      return await webClassifier.classifyImageWeb(image);
    } else {
      // Mobile implementation using TFLite
      imageFile = File(image.path);
      await loadModel();
      var result = await classifyImage(imageFile);
      Tflite.close();
      return result;
    }
  }

  loadModel() async {
    await Tflite.loadModel(
      model: "assets/model/model_unquant.tflite",
      labels: "assets/model/labels.txt",
      numThreads: 1,
    );
  }

  Future<List?> classifyImage(File image) async {
    try {
      var output = await Tflite.runModelOnImage(
          path: image.path,
          imageMean: 0.0,
          imageStd: 255.0,
          numResults: 3,
          threshold: 0.1,
          asynch: true);

      if (output == null || output.isEmpty) {
        print("⚠ Model returned empty output");
        return null;
      }

      print(
          "✓ Classification successful: ${output[0]['label']} (confidence: ${output[0]['confidence']})");
      return output;
    } catch (e) {
      print("❌ Error during classification: $e");
      return null;
    }
  }
}
