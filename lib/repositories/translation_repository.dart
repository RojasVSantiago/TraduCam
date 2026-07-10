import 'dart:async';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';

/// Repositorio encargado de traducir texto de coreano a español
/// usando el traductor on-device de ML Kit.
class TranslationRepository {
  final _translator = OnDeviceTranslator(
    sourceLanguage: TranslateLanguage.korean,
    targetLanguage: TranslateLanguage.spanish,
  );

  /// Descarga el modelo de traducción si aún no está disponible localmente.
  /// Si la descarga tarda más de 15 segundos (ej. sin internet), lanza error.
  Future<void> ensureModelDownloaded() async {
    final modelManager = OnDeviceTranslatorModelManager();
    final isDownloaded = await modelManager.isModelDownloaded(
      TranslateLanguage.korean.bcpCode,
    );
    if (!isDownloaded) {
      await modelManager
          .downloadModel(TranslateLanguage.korean.bcpCode)
          .timeout(const Duration(seconds: 15));
    }
  }

  Future<String> translate(String text) async {
    return await _translator.translateText(text);
  }

  void dispose() {
    _translator.close();
  }
}