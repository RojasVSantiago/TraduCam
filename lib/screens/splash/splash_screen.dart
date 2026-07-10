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

  @override
  void initState() {
    super.initState();
    _prepareModel();
  }

  /// Descarga el modelo de traducción y navega a HomeScreen al terminar.
  Future<void> _prepareModel() async {
    await _translationRepository.ensureModelDownloaded();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  void dispose() {
    _translationRepository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Preparando modelo de traducción...'),
          ],
        ),
      ),
    );
  }
}
