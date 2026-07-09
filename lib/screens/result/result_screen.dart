import 'dart:io';
import 'package:flutter/material.dart';
import 'package:traducam/repositories/translation_repository.dart';
import '../../repositories/text_recognition_repository.dart';

/// Pantalla que muestra la imagen capturada y el texto detectado por OCR.
class ResultScreen extends StatefulWidget {
  final String imagePath;

  // Constructor: recibe la ruta de la imagen elegida en HomeScreen.
  const ResultScreen({super.key, required this.imagePath});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final _repository = TextRecognitionRepository();
  final _translationRepository = TranslationRepository(); // nuevo
  String? _recognizedText;
  String? _translatedText; // nuevo
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _runOcr();
  }

  Future<void> _runOcr() async {
    final text = await _repository.recognizeText(widget.imagePath);
    if (!mounted) return;

    setState(() {
      _recognizedText = text;
    });

    // Solo traducimos si el OCR encontró texto.
    if (text.isNotEmpty) {
      await _translationRepository.ensureModelDownloaded(); // temporal
      final translated = await _translationRepository.translate(text);
      if (!mounted) return;
      setState(() {
        _translatedText = translated;
      });
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _repository.dispose();
    _translationRepository.dispose(); // nuevo
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Imagen capturada o elegida desde HomeScreen.
            Image.file(File(widget.imagePath)),
            const SizedBox(height: 16),

            // Cargando mientras corre el OCR.
            if (_isLoading)
              const Center(child: CircularProgressIndicator())

            // No se detectó texto en la imagen.
            else if (_recognizedText == null || _recognizedText!.isEmpty)
              Column(
                children: [
                  const Text('No se detectó texto, intenta de nuevo.'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Volver a intentar'),
                  ),
                ],
              )

            // Texto detectado, se muestra en pantalla.
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_recognizedText!, style: const TextStyle(fontSize: 18)),
                  const Divider(height: 24),
                  const Text('Traducción:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(_translatedText ?? 'Traduciendo...'),
                ],
              ),
          ],
        ),
      ),
    );
  }
}