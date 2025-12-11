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
    required this.id, required this.nombre, required this.marca,
    required this.talla, required this.color, required this.precio,
    required this.stock, required this.descripcion, this.imagenUrl = '',
  });
}