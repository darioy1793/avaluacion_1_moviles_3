import 'package:flutter/material.dart';

class Ventana1screen extends StatefulWidget {
  const Ventana1screen({super.key});

  @override
  State<Ventana1screen> createState() => _Ventana1screenState();
}

class _Ventana1screenState extends State<Ventana1screen> {
  TextEditingController volumen = TextEditingController();
  TextEditingController horas = TextEditingController();
  TextEditingController minutos = TextEditingController();
  TextEditingController equipo = TextEditingController();
  TextEditingController horaInicio = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        
        children: [
          const Text(
            "Cálculo de goteo de suero",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          campo(volumen, "Volumen a infundir (mL)"),
          campo(horas, "Horas"),
          campo(minutos, "Minutos"),
          campo(equipo, "Tipo de equipo (macro / micro)"),
          campo(horaInicio, "Hora de inicio (hh:mm)"),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FilledButton(onPressed: calcular, child: const Text("Calcular")),
              OutlinedButton(onPressed: limpiar, child: const Text("Limpiar")),
            ],
          ),
        ],
      ),
    );
  }

  Widget campo(TextEditingController controller, String etiqueta) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: etiqueta, border: const OutlineInputBorder()),
      ),
    );
  }

  void mostrarAlerta(String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cerrar"),
          ),
        ],
      ),
    );
  }

  void calcular() {
    
    if (volumen.text.isEmpty ||
        horas.text.isEmpty ||
        minutos.text.isEmpty ||
        equipo.text.isEmpty ||
        horaInicio.text.isEmpty) {
      mostrarAlerta("Error", "Error: todos los campos son obligatorios.");
      return;
    }

    double? vol = double.tryParse(volumen.text);
    int? h = int.tryParse(horas.text);
    int? m = int.tryParse(minutos.text);
    if (vol == null || h == null || m == null) {
      mostrarAlerta("Error", "Error: volumen, horas y minutos deben ser numéricos.");
      return;
    }

    String tipo = equipo.text.toLowerCase();
    int factor = 0;
    if (tipo == "macro") {
      factor = 20;
    } else if (tipo == "micro") {
      factor = 60;
    } else {
      mostrarAlerta("Error", "Error: el tipo de equipo debe ser macro o micro.");
      return;
    }

    List<String> partes = horaInicio.text.split(":");
    if (partes.length != 2 || partes[0].length != 2 || partes[1].length != 2) {
      mostrarAlerta("Error", "Error: la hora debe tener el formato hh:mm.");
      return;
    }
    int? horaIni = int.tryParse(partes[0]);
    int? minIni = int.tryParse(partes[1]);
    if (horaIni == null || minIni == null || horaIni > 23 || minIni > 59 || horaIni < 0 || minIni < 0) {
      mostrarAlerta("Error", "Error: la hora debe tener el formato hh:mm.");
      return;
    }

    
    int minutosTotales = h * 60 + m;
    if (minutosTotales <= 0) {
      mostrarAlerta("Error", "Error: el tiempo debe ser mayor a 0.");
      return;
    }

    int gotasMin = (vol * factor / minutosTotales).round();
    double mlHora = vol * 60 / minutosTotales;

    int fin = horaIni * 60 + minIni + minutosTotales;
    int dias = fin ~/ 1440; // 1440 minutos = 24 horas
    fin = fin % 1440;
    String hh = (fin ~/ 60).toString().padLeft(2, '0');
    String mm = (fin % 60).toString().padLeft(2, '0');
    String horaFin = "$hh:$mm";
    if (dias == 1) {
      horaFin = "$horaFin (al día siguiente)";
    } else if (dias > 1) {
      horaFin = "$horaFin (después de $dias días)";
    }

    mostrarAlerta(
      "Resultado",
      "Gotas por minuto: ${gotasMin.toStringAsFixed(2)}\n"
          "mL por hora: ${mlHora.toStringAsFixed(2)}\n"
          "Hora de finalización: $horaFin",
    );
  }

  void limpiar() {
    volumen.clear();
    horas.clear();
    minutos.clear();
    equipo.clear();
    horaInicio.clear();
  }
}
