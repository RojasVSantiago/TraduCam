# TraduCam 📷🇰🇷

> Traduce texto en coreano a español tomando una foto o eligiendo una imagen de galería.
> Translate Korean text to Spanish by taking a photo or picking one from your gallery.

## Capturas de pantalla / Screenshots
<p align="center">
  <div align="center" style="display:inline-block; width:44%; margin:0 1%;">
    <p><strong>Inicio / Home</strong></p>
    <img src="screenshots/home.jpg" width="100%" alt="Pantalla"/>
  </div>
  <div align="center" style="display:inline-block; width:44%; margin:0 1%;">
    <p><strong>Resultado / Result</strong></p>
    <img src="screenshots/result.jpg" width="100%" alt="Pantalla"/>
  </div>
</p>
## Funcionalidades / Features
 
**Español**
- Captura de foto desde la cámara o selección desde galería
- Reconocimiento de texto (OCR) en coreano usando ML Kit
- Traducción automática del texto detectado al español
- Todo el procesamiento ocurre on-device — sin backend, sin API keys, sin conexión requerida después de la primera descarga del modelo
- Descarga anticipada del modelo de traducción al iniciar la app, con manejo de error si falla por falta de conexión

**English**
- Photo capture from camera or gallery selection
- Korean text recognition (OCR) using ML Kit
- Automatic translation of detected text to Spanish
- All processing happens on-device — no backend, no API keys, no connection required after the initial model download
- Upfront translation model download on app start, with error handling if it fails due to no connection
## Limitación actual / Current limitation
 
**Español:** La calidad de la traducción es funcional pero básica — el modelo on-device de ML Kit puede producir traducciones imprecisas o ambiguas en frases complejas. No se recomienda usarla como fuente 100% confiable, especialmente en contextos donde el significado exacto importa.

**English:** Translation quality is functional but basic — ML Kit's on-device model can produce imprecise or ambiguous translations for complex phrases. It should not be relied on as a 100% accurate source, especially where exact meaning matters.

## Arquitectura / Architecture

Repository Pattern (sin gestor de estado — StatefulWidget es suficiente para el alcance actual)

- **Repositorios** — `TextRecognitionRepository` (OCR), `TranslationRepository` (traducción)
- **Pantallas** — `SplashScreen` (descarga del modelo), `HomeScreen` (captura de imagen), `ResultScreen` (OCR + traducción)

## Tecnologías / Tech Stack

| Tecnología                    | Uso                                                                                                               |
| ----------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| Flutter 3.44.1                | Framework mobile                                                                                                  |
| Dart 3.11.5                   | Lenguaje                                                                                                          |
| image_picker                  | Captura desde cámara/galería                                                                                      |
| google_mlkit_text_recognition | OCR en coreano, on-device                                                                                         |
| google_mlkit_translation      | Traducción coreano-español, on-device                                                                             |
| camera                        | Incluida para una futura mejora (traducción en tiempo real sobre el preview de cámara); aún no integrada en la UI |

## Configuración / Setup

### 1. Clonar el repositorio / Clone the repository

```
git clone https://github.com/RojasVSantiago/Traducam.git
cd Traducam
```

### 2. Instalar dependencias / Install dependencies

```
flutter pub get
```

### 3. Dependencia nativa Android para OCR en coreano / Android native dependency for Korean OCR

Verifica que `android/app/build.gradle.kts` incluya:

```
implementation("com.google.mlkit:text-recognition-korean:16.0.1")
```

### 4. Correr la app / Run the app

```
flutter run
```

## Decisiones técnicas / Technical decisions

- **Sin backend ni Firebase** — todo el procesamiento (OCR y traducción) ocurre on-device con ML Kit, lo que elimina la necesidad de API keys y mantiene la app funcional sin conexión tras la primera descarga del modelo
- **Descarga anticipada del modelo** — se descarga al iniciar la app en vez de esperar al primer uso, para que la traducción sea instantánea una vez que el usuario toma la foto
- **image_picker en vez de camera para captura** — se prioriza simplicidad; el paquete `camera` se agregó pensando en una futura mejora con overlay de traducción en tiempo real
- **Traducción on-device vs. calidad** — se priorizó un traductor gratuito y offline (ML Kit) sobre alternativas más precisas basadas en API (ej. Google Cloud Translation), aceptando una menor calidad de traducción a cambio de no depender de backend ni costos asociados

## Autor / Author

**Santiago Rojas**

- GitHub: [RojasVSantiago](https://github.com/RojasVSantiago)
- LinkedIn: [srojasv](https://www.linkedin.com/in/srojasv/)

## Licencia / License

MIT License — libre para usar y modificar.
