class Producto {
  final int? id;
  final String nombre;
  final String categoria;
  final double precio;

  Producto({
    this.id,
    required this.nombre,
    required this.categoria,
    required this.precio,
  });

  // Convertir de Supabase > objeto
  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'],
      nombre: map['nombre_producto'],
      categoria: map['categoria'],
      precio: (map['precio'] as num).toDouble(),
    );
  }

  // Convertir objeto > Supabase
  Map<String, dynamic> toMap() {
    return {
      'nombre_producto': nombre,
      'categoria': categoria,
      'precio': precio,
    };
  }
}