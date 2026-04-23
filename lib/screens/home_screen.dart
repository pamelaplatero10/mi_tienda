import 'package:flutter/material.dart';
import 'add_product_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi Tienda"),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🖼️ LOGO
            Image.asset(
              'assets/images/tienda.png',
              height: 150,
            ),

            const SizedBox(height: 20),

            // 🏪 TÍTULO
            const Text(
              "Mi Tienda",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // 📝 SUBTEXTO
            const Text(
              "Bienvenido a tu inventario",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),

      // ➕ BOTÓN PARA IR A AGREGAR PRODUCTO
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddProductScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}