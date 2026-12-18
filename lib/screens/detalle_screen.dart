import 'package:flutter/material.dart';
import 'package:ejercicios_app/models/cancion.dart';

class DetalleScreen extends StatelessWidget {
  final Cancion cancion;

  const DetalleScreen(this.cancion, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(cancion.titulo)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Image.network(cancion.portada, height: 250, fit: BoxFit.cover),
          const SizedBox(height: 15),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.album),
                  title: const Text("Álbum"),
                  subtitle: Text("${cancion.album} (${cancion.anioAlbum})"),
                ),
                ListTile(
                  leading: const Icon(Icons.category),
                  title: const Text("Género del artista"),
                  subtitle: Text(cancion.genero),
                ),
                ListTile(
                  leading: const Icon(Icons.speed),
                  title: const Text("BPM"),
                  subtitle: Text("${cancion.bpm}"),
                ),
                ListTile(
                  leading: const Icon(Icons.emoji_events, color: Colors.amber),
                  title: const Text("Premios"),
                  subtitle: Text(cancion.premios.join("\n")),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
