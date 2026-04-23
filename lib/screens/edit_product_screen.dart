import 'package:flutter/material.dart';

class EditProductScreen extends StatefulWidget {
  final String nombre;
  final String categoria;
  final double precio;

  const EditProductScreen({
    super.key,
    required this.nombre,
    required this.categoria,
    required this.precio,
  });

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {

  late TextEditingController nombreController;
  late TextEditingController categoriaController;
  late TextEditingController precioController;

  @override
  void initState() {
    super.initState();

    // 🔥 PRELLENAR DATOS (esto es clave)
    nombreController = TextEditingController(text: widget.nombre);
    categoriaController = TextEditingController(text: widget.categoria);
    precioController = TextEditingController(text: widget.precio.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Editar Producto"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: "Nombre"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: categoriaController,
              decoration: const InputDecoration(labelText: "Categoría"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: precioController,
              decoration: const InputDecoration(labelText: "Precio"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                print("Guardar cambios");
              },
              child: const Text("Actualizar"),
            )
          ],
        ),
      ),
    );
  }
}