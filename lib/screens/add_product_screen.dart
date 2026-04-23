import 'package:flutter/material.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController categoriaController = TextEditingController();
  final TextEditingController precioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agregar Producto"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: "Nombre del producto",
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: categoriaController,
              decoration: const InputDecoration(
                labelText: "Categoría",
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Precio",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                String nombre = nombreController.text;
                String categoria = categoriaController.text;
                String precio = precioController.text;

                print("Producto: $nombre - $categoria - $precio");

                //Supabase

              },
              child: const Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}