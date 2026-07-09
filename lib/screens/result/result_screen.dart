import 'dart:io';
import 'package:flutter/material.dart';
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
  String? _recognizedText;
  bool _isLoading = true;

  @override
  void initState() {
    // Se ejecuta el OCR apenas la pantalla se construye
    // ninguna acción del usuario.
    super.initState();
    _runOcr();
  }

  /// Corre el OCR sobre la imagen y actualiza el estado con el resultado.
  Future<void> _runOcr() async {
    final text = await _repository.recognizeText(widget.imagePath);
    // Evita actualizar el estado si el usuario ya salió de la pantalla.
    if (!mounted) return;
    setState(() {
      _recognizedText = text;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    // Libera el reconocedor de ML Kit al cerrar la pantalla.
    _repository.dispose();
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
              Text(
                _recognizedText!,
                style: const TextStyle(fontSize: 18),
              ),
          ],
        ),
      ),
    );
  }
}