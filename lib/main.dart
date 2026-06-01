import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SelectorColorScreen(),
    );
  }
}

class ContadorAsistencia extends StatefulWidget {
  const ContadorAsistencia({super.key});

  @override
  State<ContadorAsistencia> createState() => _ContadorAsistenciaState();
}

class _ContadorAsistenciaState extends State<ContadorAsistencia> {
  int contador = 0;

  void incrementarContador() {
    setState(() {
      contador++;
    });
  }

  void decrementarContador() {
    setState(() {
      contador--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador de Asistencia Evento')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Número de Asistentes:', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),

            if (contador < 0)
              Text(
                'Error: El número de asistentes no puede ser negativo',
                style: TextStyle(fontSize: 18, color: Colors.red),
                textAlign: TextAlign.center,
              )
            else
              Text(
                '$contador',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: incrementarContador,
                  child: Text('Incrementar'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: decrementarContador,
                  child: Text('Decrementar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


class SelectorColorScreen extends StatefulWidget {
  const SelectorColorScreen({super.key});

  @override
  State<SelectorColorScreen> createState() => _SelectorColorScreenState();
}

class _SelectorColorScreenState extends State<SelectorColorScreen> {
  Color fondoColor = Colors.white;

  void cambiarColorFondo(Color nuevoColor) {
    setState(() {
      fondoColor = nuevoColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: fondoColor,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Selecciona un color",
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () => cambiarColorFondo(Colors.blue),
                child: const Text("Azul"),
              ),

              ElevatedButton(
                onPressed: () => cambiarColorFondo(Colors.green),
                child: const Text("Verde"),
              ),

              ElevatedButton(
                onPressed: () => cambiarColorFondo(Colors.orange),
                child: const Text("Naranja"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TareasScreen extends StatefulWidget {
  const TareasScreen({super.key});

  @override
  State<TareasScreen> createState() => _TareasScreenState();
}

class _TareasScreenState extends State<TareasScreen> {
  final TextEditingController inputController = TextEditingController();
  List<String> listaTareas = [];

  void agregarNuevaTarea() {
    if (inputController.text.trim().isEmpty) return;

    setState(() {
      listaTareas.add(inputController.text);
      inputController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tareas")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: inputController,
              decoration: const InputDecoration(
                hintText: "Escribe una tarea",
              ),
            ),
          ),

          ElevatedButton(
            onPressed: agregarNuevaTarea,
            child: const Text("Agregar"),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: listaTareas.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(listaTareas[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TemperaturaScreen extends StatefulWidget {
  const TemperaturaScreen({super.key});

  @override
  State<TemperaturaScreen> createState() => _TemperaturaScreenState();
}

class _TemperaturaScreenState extends State<TemperaturaScreen> {
  int valorTemperatura = 20;

  void aumentarTemperatura() {
    setState(() {
      valorTemperatura++;
    });
  }

  void disminuirTemperatura() {
    setState(() {
      valorTemperatura--;
    });
  }

  String obtenerMensaje() {
    if (valorTemperatura < 18) return "Frío";
    if (valorTemperatura <= 25) return "Agradable";
    return "Caluroso";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Temperatura")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("$valorTemperatura°C", style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 10),
            Text(obtenerMensaje(), style: const TextStyle(fontSize: 20)),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: disminuirTemperatura, child: const Text("-")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: aumentarTemperatura, child: const Text("+")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PeliculasScreen extends StatefulWidget {
  const PeliculasScreen({super.key});

  @override
  State<PeliculasScreen> createState() => _PeliculasScreenState();
}

class _PeliculasScreenState extends State<PeliculasScreen> {
  List<Map<String, dynamic>> listaPeliculas = [
    {"nombre": "Avatar", "fav": false},
    {"nombre": "Interestelar", "fav": false},
    {"nombre": "Titanic", "fav": false},
    {"nombre": "Minecraft Movie", "fav": false},
    {"nombre": "Deadpool", "fav": false},
  ];

  void cambiarFavorito(int index) {
    setState(() {
      listaPeliculas[index]["fav"] = !listaPeliculas[index]["fav"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Películas")),
      body: ListView.builder(
        itemCount: listaPeliculas.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(listaPeliculas[index]["nombre"]),
            trailing: IconButton(
              icon: Icon(
                listaPeliculas[index]["fav"]
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () => cambiarFavorito(index),
            ),
          );
        },
      ),
    );
  }
}