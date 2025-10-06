import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FadeInImage demo',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const imageUrl = 'https://picsum.photos/id/237/800/600'; // Ejemplo

    return Scaffold(
      appBar: AppBar(title: const Text('FadeInImage con placeholder')),
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: FadeInImage.memoryNetwork(
            placeholder: kTransparentImage, // placeholder en memoria
            image: imageUrl, // imagen de red
            width: 320,
            height: 200,
            fit: BoxFit.cover,
            // Animaciones suaves (puedes ajustar tiempos/curvas):
            fadeInDuration: const Duration(milliseconds: 800),
            fadeOutDuration: const Duration(milliseconds: 200),
            placeholderFit: BoxFit.cover,
            // Manejo de errores (red o placeholder):
            imageErrorBuilder: (context, error, stackTrace) => const SizedBox(
              width: 320,
              height: 200,
              child: Center(child: Icon(Icons.broken_image, size: 48)),
            ),
            placeholderErrorBuilder: (context, error, stackTrace) =>
                const SizedBox(
                  width: 320,
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                ),
          ),
        ),
      ),
    );
  }
}
