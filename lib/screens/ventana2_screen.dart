import 'package:flutter/material.dart';

class Ventana2screen extends StatefulWidget {
  const Ventana2screen({super.key});

  @override
  State<Ventana2screen> createState() => _Ventana2screenState();
}

class _Ventana2screenState extends State<Ventana2screen> {
  TextEditingController peso = TextEditingController();
  TextEditingController estatura = TextEditingController();
  TextEditingController edad = TextEditingController();
  TextEditingController sexo = TextEditingController();
  TextEditingController nivel = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
    
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/fondo.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
       
        color: const Color.fromARGB(189, 190, 170, 170),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                "Calorías diarias y proteína",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              campo(peso, "Peso (kg)"),
              campo(estatura, "Estatura (cm)"),
              campo(edad, "Edad (años)"),
              campo(sexo, "Sexo (H / M)"),
              campo(nivel, "Nivel de actividad (1-4)"),
              const Text(
                "1: sedentario · 2: ligero · 3: moderado · 4: intenso",
                style: TextStyle(fontSize: 13),
              ),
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
        ),
      ),
    );
  }

  Widget campo(TextEditingController controller, String etiqueta) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: etiqueta,
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: const Color.fromARGB(255, 207, 193, 193),
        ),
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
    
    if (peso.text.isEmpty ||
        estatura.text.isEmpty ||
        edad.text.isEmpty ||
        sexo.text.isEmpty ||
        nivel.text.isEmpty) {
      mostrarAlerta("Error", "Error: todos los campos son obligatorios.");
      return;
    }

   
    double? p = double.tryParse(peso.text);
    double? e = double.tryParse(estatura.text);
    double? a = double.tryParse(edad.text);
    int? n = int.tryParse(nivel.text);
    if (p == null || e == null || a == null || n == null) {
      mostrarAlerta("Error", "Error: peso, estatura, edad y nivel deben ser numéricos.");
      return;
    }

    
    String s = sexo.text.toUpperCase();
    if ((s != "H" && s != "M") || n < 1 || n > 4) {
      mostrarAlerta("Error", "Error: opción no válida.");
      return;
    }

    if (p <= 0 || e <= 0 || a <= 0) {
      mostrarAlerta("Error", "Error: los valores deben ser positivos.");
      return;
    }

    double tmb = 0;
    if (s == "H") {
      tmb = 88.362 + 13.397 * p + 4.799 * e - 5.677 * a;
    } else {
      tmb = 447.593 + 9.247 * p + 3.098 * e - 4.330 * a;
    }

  
    double factor = 0;
    if (n == 1) {
      factor = 1.2;
    } else if (n == 2) {
      factor = 1.375;
    } else if (n == 3) {
      factor = 1.55;
    } else {
      factor = 1.725;
    }
    double calorias = tmb * factor;

  
    double proteina = 0;
    if (n == 1 || n == 2) {
      proteina = p * 0.8;
    } else {
      proteina = p * 1.6;
    }

    mostrarAlerta(
      "Resultado",
      "TMB: ${tmb.toStringAsFixed(2)} kcal\n"
          "Calorías diarias: ${calorias.toStringAsFixed(2)} kcal\n"
          "Proteína: ${proteina.toStringAsFixed(2)} g",
    );
  }

  void limpiar() {
    peso.clear();
    estatura.clear();
    edad.clear();
    sexo.clear();
    nivel.clear();
  }
}
