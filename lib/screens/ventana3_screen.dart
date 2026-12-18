import 'package:flutter/material.dart';
import 'package:ejercicios_app/models/cancion.dart';
import 'package:ejercicios_app/screens/detalle_screen.dart';

class Ventana3screen extends StatelessWidget {
  final List<Cancion> canciones;
  final bool cargando;
  final String error;

  const Ventana3screen(this.canciones, this.cargando, this.error, {super.key});

  @override
  Widget build(BuildContext context) {
 
    if (cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error != "") {
      return Center(
        child: Text(error, style: const TextStyle(color: Color.fromARGB(255, 25, 177, 53), fontSize: 16)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: canciones.length,
      itemBuilder: (context, index) {
        Cancion cancion = canciones[index];
        return Card(
          child: ListTile(
            leading: Image.network(cancion.portada, width: 60, height: 60, fit: BoxFit.cover),
            title: Text(cancion.titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(cancion.artista),
            trailing: Text(cancion.duracion),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetalleScreen(cancion)),
              );
            },
          ),
        );
      },
    );
  }
}
