class Prenda {
  String id;
  String nombre;
  String marca;
  String talla;
  String color;
  double precio;
  int stock;
  String descripcion;
  String imagenUrl;

  Prenda({
    required this.id,
    required this.nombre,
    required this.marca,
    required this.talla,
    required this.color,
    required this.precio,
    required this.stock,
    required this.descripcion,
    this.imagenUrl = '',
  });

  // Convertir a Map para guardar
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'marca': marca,
      'talla': talla,
      'color': color,
      'precio': precio,
      'stock': stock,
      'descripcion': descripcion,
      'imagenUrl': imagenUrl,
    };
  }

  // Crear desde Map al cargar
  factory Prenda.fromMap(Map<String, dynamic> map) {
    return Prenda(
      id: map['id'],
      nombre: map['nombre'],
      marca: map['marca'],
      talla: map['talla'],
      color: map['color'],
      precio: map['precio'].toDouble(),
      stock: map['stock'],
      descripcion: map['descripcion'],
      imagenUrl: map['imagenUrl'] ?? '',
    );
  }
}
