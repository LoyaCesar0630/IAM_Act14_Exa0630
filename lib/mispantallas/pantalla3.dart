import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MENÚ KINSUI"),
        backgroundColor: Colors.amber[800],
        actions: const [Icon(Icons.shopping_cart), Icon(Icons.favorite_border)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SearchBar(
              leading: Icon(Icons.search),
              hintText: "Buscar tu rollo favorito...",
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: _itemsMenu(),
              ),
            ),
            const SizedBox(height: 10),
            Image.network("https://raw.githubusercontent.com/LoyaCesar0630/Imagenes-para-flutter-6TO-I-11-FEB-2026/refs/heads/main/roll.jpeg", height: 60),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50), backgroundColor: Colors.black),
              onPressed: () {}, 
              child: const Text("AGREGAR A MI ORDEN", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _itemsMenu() {
    final rollos = [
      {"n": "CALIFORNIA ROLL", "p": "\$120"},
      {"n": "PHILADELPHIA ROLL", "p": "\$135"},
      {"n": "DRAGON ROLL", "p": "\$180"},
      {"n": "EYE OF THE TIGER", "p": "\$165"},
      {"n": "KAPPA MAKI", "p": "\$90"},
      {"n": "KINSUI SPECIAL", "p": "\$210"},
    ];
    return rollos.map((r) => Column(
      children: [
        ListTile(
          leading: const Icon(Icons.restaurant_menu, color: Colors.red),
          title: Text(r['n']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: Text(r['p']!, style: const TextStyle(color: Colors.green, fontSize: 16)),
        ),
        const Divider(),
      ],
    )).toList();
  }
}