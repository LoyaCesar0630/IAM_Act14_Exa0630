import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("WELCOME TO KINSUI"),
        backgroundColor: Colors.black, // Color diferente
        foregroundColor: Colors.white,
        actions: const [Icon(Icons.info_outline), Icon(Icons.location_on)],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              const Text("KINSUI", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, letterSpacing: 4)),
              const Text("SUSHI & BAR", style: TextStyle(fontSize: 18, color: Colors.redAccent)),
              const SizedBox(height: 30),
              // Tu imagen de Logo o Personaje desde GitHub
              Image.network(
                "https://raw.githubusercontent.com/LoyaCesar0630/Imagenes-para-flutter-6TO-I-11-FEB-2026/refs/heads/main/KINSUI-EXPRESS.jpg", 
                height: 220,
              ),
              const SizedBox(height: 20),
              // DATOS DEL ALUMNO
              const Text("Cesar Loya", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Text("GRUPO: 6I", style: TextStyle(color: Colors.grey, fontSize: 16)),
              const SizedBox(height: 40),
              const TextField(decoration: InputDecoration(labelText: "NÚMERO DE MESA", border: OutlineInputBorder())),
              const SizedBox(height: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[900], 
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50)
                ),
                onPressed: () => Navigator.pushNamed(context, '/pantalla2'),
                child: const Text("ENTRAR AL MENÚ"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}