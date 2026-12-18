import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ejercicios_app/models/cancion.dart';
import 'package:ejercicios_app/screens/ventana1_screen.dart';
import 'package:ejercicios_app/screens/ventana2_screen.dart';
import 'package:ejercicios_app/screens/ventana3_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const Cuerpo(),
    );
  }
}

class Cuerpo extends StatefulWidget {
  const Cuerpo({super.key});

  @override
  State<Cuerpo> createState() => _CuerpoState();
}

class _CuerpoState extends State<Cuerpo> {
  int indice = 0;

  List<Cancion> canciones = [];
  bool cargando = true;
  String error = "";
  String duracionTotal = "";

  @override
  void initState() {
    super.initState();
    cargarCanciones();
  }

  void cargarCanciones() async {
    try {
      var url = Uri.parse("https://jritsqmet.github.io/web-api/assets/json/musica2.json");
      var respuesta = await http.get(url);
      var datos = jsonDecode(respuesta.body);

      List<Cancion> lista = [];
      for (var item in datos["musica"]) {
        lista.add(Cancion.fromJson(item));
      }

      int totalSegundos = 0;
      for (var cancion in lista) {
        totalSegundos = totalSegundos + cancion.duracionSegundos;
      }
      String minutos = (totalSegundos ~/ 60).toString().padLeft(2, '0');
      String segundos = (totalSegundos % 60).toString().padLeft(2, '0');

      setState(() {
        canciones = lista;
        duracionTotal = "$minutos:$segundos";
        cargando = false;
      });
    } catch (e) {
      setState(() {
        error = "No se pudieron cargar los datos. Revisa tu conexión.";
        cargando = false;
      });
    }
  }

  void mostrarInformacion() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Información"),
        content: const Text(
          "Título: Ejercicios de Programación\n"
          "Programador: Dario Almachi\n"
          "Carrera: Desarrollo de Software",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cerrar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> ventanas = [
      const Ventana1screen(),
      const Ventana2screen(),
      Ventana3screen(canciones, cargando, error),
    ];

    String titulo = "";
    Color colorBarra = Colors.indigo; 
    if (indice == 0) {
      titulo = "Goteo de Suero";
      colorBarra = const Color.fromARGB(255, 95, 164, 225);
    } else if (indice == 1) {
      titulo = "Calorías y Proteína";
      colorBarra = const Color.fromARGB(255, 199, 235, 16);
    } else {
      titulo = "Música - Total: $duracionTotal";
      colorBarra = const Color.fromARGB(255, 60, 143, 113);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: colorBarra,  
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: mostrarInformacion,
          ),
        ],
      ),
      body: IndexedStack(index: indice, children: ventanas),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indice,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        onTap: (value) => setState(() {
          indice = value;
        }),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.water_drop), label: "Suero"),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: "Calorías"),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: "Música"),
        ],
      ),
    );
  }
}
