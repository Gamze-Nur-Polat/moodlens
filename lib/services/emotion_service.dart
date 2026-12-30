import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_litert/flutter_litert.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

import '../core/errors.dart';
import '../models/mood_models.dart';
import 'face_preprocessor.dart';

/// Yüzü bulur ve duyguyu tamamen cihaz üzerinde tahmin eder.
class EmotionService {
  Interpreter? _interpreter;
  List<String>? _labels;
  final _detector = FaceDetector(
    options: FaceDetectorOptions(performanceMode: FaceDetectorMode.accurate),
  );

  Future<EmotionPrediction> analyze(String imagePath) async {
    final faces = await _detector.processImage(
      InputImage.fromFilePath(imagePath),
    );
    if (faces.isEmpty) {
      throw const AppException(
        'Yüz bulunamadı. Aydınlık bir yerde, yüzünüz tam görünecek şekilde tekrar deneyin.',
      );
    }
    double area(Face f) => f.boundingBox.width * f.boundingBox.height;
    final box = faces.reduce((a, b) => area(a) >= area(b) ? a : b).boundingBox;

    final codec = await ui.instantiateImageCodec(
      await File(imagePath).readAsBytes(),
    );
    final image = (await codec.getNextFrame()).image;
    codec.dispose();
    final pixels = await image.toByteData();
    final width = image.width;
    final height = image.height;
    image.dispose();
    if (pixels == null) throw const AppException('Fotoğraf okunamadı.');

    final face = prepareFace(
      rgba: pixels.buffer.asUint8List(),
      width: width,
      height: height,
      left: box.left.round(),
      top: box.top.round(),
      faceWidth: box.width.round(),
      faceHeight: box.height.round(),
    );

    final interpreter = _interpreter ??= await Interpreter.fromAsset(
      'assets/models/emotion_model.tflite',
    );
    final labels = _labels ??= (await rootBundle.loadString(
      'assets/models/labels.txt',
    )).split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();

    final input = [
      List.generate(
        faceInputSize,
        (y) => List.generate(
          faceInputSize,
          (x) => [face[y * faceInputSize + x].toDouble()],
        ),
      ),
    ];
    final output = [List<double>.filled(labels.length, 0)];
    interpreter.run(input, output);
    return EmotionPrediction({
      for (var i = 0; i < labels.length; i++) labels[i]: output[0][i],
    });
  }

  void dispose() {
    _interpreter?.close();
    _detector.close();
  }
}
