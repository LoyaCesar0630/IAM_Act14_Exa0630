import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("DETECTOR DE SUSHI"),
        backgroundColor: Colors.redAccent,
        actions: const [Icon(Icons.qr_code_scanner), Icon(Icons.help)],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text("Analizando tu orden...", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 10),
          Center(
            child: Image.network(
              "https://raw.githubusercontent.com/LoyaCesar0630/Imagenes-para-flutter-6TO-I-11-FEB-2026/refs/heads/main/pancoroll.jpeg",
              height: 280,
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: ListView(
                children: const [
                  ListTile(title: Text("SALMON ROLL (4 PCS)"), trailing: Text("240 CAL")),
                  ListTile(title: Text("EDAMAMES SPICY"), trailing: Text("120 CAL")),
                  ListTile(title: Text("SASHIMI ATÚN"), trailing: Text("150 CAL")),
                  ListTile(title: Text("GINGER & WASABI"), trailing: Text("10 CAL")),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text("VOLVER")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white),
                  onPressed: () => Navigator.pushNamed(context, '/pantalla3'),
                  child: const Text("BUSCAR MÁS"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}