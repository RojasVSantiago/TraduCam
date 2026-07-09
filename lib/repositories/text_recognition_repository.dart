import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

/// usando el OCR on-device de ML Kit.
class TextRecognitionRepository {
  // Instancia del reconocedor configurada para el script coreano (Hangul).
  final _recognizer = TextRecognizer(script: TextRecognitionScript.korean);

  /// Recibe la ruta de una imagen local y devuelve el texto detectado.
  /// Si no hay texto, devuelve un String vacío.
  Future<String> recognizeText(String imagePath) async {
    final inputImage = InputImage.fromFile(File(imagePath));
    final RecognizedText result = await _recognizer.processImage(inputImage);
    return result.text;
  }

  /// Libera los recursos nativos del reconocedor.
  void dispose() {
    _recognizer.close();
  }
}