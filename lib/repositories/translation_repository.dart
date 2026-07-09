import 'package:google_mlkit_translation/google_mlkit_translation.dart';

/// Repositorio encargado de traducir texto de coreano a español
/// usando el traductor on-device de ML Kit.
class TranslationRepository {
  // Traductor configurado para coreano como origen y español como destino.
  final _translator = OnDeviceTranslator(
    sourceLanguage: TranslateLanguage.korean,
    targetLanguage: TranslateLanguage.spanish,
  );

  /// Descarga el modelo de traducción si aún no está disponible localmente.
  /// (Temporal para pruebas — en el Commit 3 se dispara al iniciar la app).
  Future<void> ensureModelDownloaded() async {
    final modelManager = OnDeviceTranslatorModelManager();
    final isDownloaded = await modelManager.isModelDownloaded(
      TranslateLanguage.korean.bcpCode,
    );
    if (!isDownloaded) {
      await modelManager.downloadModel(TranslateLanguage.korean.bcpCode);
    }
  }

  /// Recibe el texto en coreano y devuelve su traducción al español.
  Future<String> translate(String text) async {
    return await _translator.translateText(text);
  }

  /// Libera los recursos nativos del traductor.
  void dispose() {
    _translator.close();
  }
}