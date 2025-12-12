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
    this.marca = '',
    this.talla = '',
    this.color = '',
    required this.precio,
    required this.stock,
    this.descripcion = '',
    this.imagenUrl = '',
  });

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

  factory Prenda.fromMap(Map<String, dynamic> map, String id) {
    return Prenda(
      id: id,
      nombre: map['nombre'] ?? '',
      marca: map['marca'] ?? '',
      talla: map['talla'] ?? '',
      color: map['color'] ?? '',
      precio: (map['precio'] as num?)?.toDouble() ?? 0.0,
      stock: (map['stock'] as num?)?.toInt() ?? 0,
      descripcion: map['descripcion'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
    );
  }
}



