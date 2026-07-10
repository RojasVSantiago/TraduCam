import 'package:flutter/material.dart';
import '../../repositories/translation_repository.dart';
import '../home/home_screen.dart';

/// Pantalla inicial que descarga el modelo de traducción antes de
/// dejar entrar al usuario a HomeScreen. Solo tarda la primera vez
/// que se instala la app.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final _translationRepository = TranslationRepository();
  bool _hasError = false; // true si falla la descarga del modelo

  @override
  void initState() {
    super.initState();
    _prepareModel();
  }

  /// Descarga el modelo de traducción y navega a HomeScreen al terminar.
  /// Si falla (ej. sin internet en la primera instalación), muestra error.
  Future<void> _prepareModel() async {
    setState(() => _hasError = false);

    try {
      await _translationRepository.ensureModelDownloaded();
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _hasError = true);
    }
  }

  @override
  void dispose() {
    _translationRepository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _hasError
              ? [
                  const Icon(Icons.wifi_off, size: 48),
                  const SizedBox(height: 16),
                  const Text(
                    'No se pudo descargar el modelo de traducción.\n'
                    'Verifica tu conexión a internet.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _prepareModel,
                    child: const Text('Reintentar'),
                  ),
                ]
              : const [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Preparando modelo de traducción...'),
                ],
        ),
      ),
    );
  }
}