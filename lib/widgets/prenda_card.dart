import 'package:flutter/material.dart';
import '../models/prenda_model.dart';

class PrendaCard extends StatelessWidget {
  final Prenda prenda;
  final VoidCallback onTap;

  const PrendaCard({super.key, required this.prenda, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: Colors.grey.shade800,
          child: prenda.imagenUrl.isNotEmpty
              ? ClipOval(
                  child: Image.network(
                    prenda.imagenUrl,
                    fit: BoxFit.cover,
                    width: 60,
                    height: 60,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.error,
                          size: 30, color: Colors.white);
                    },
                  ),
                )
              : const Icon(Icons.checkroom, size: 30, color: Colors.white),
        ),
        title: Text(
          prenda.nombre,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Marca: ${prenda.marca}'),
            Text('Talla: ${prenda.talla} | Color: ${prenda.color}'),
            Text(
              '€${prenda.precio.toStringAsFixed(2)}',
              style: TextStyle(
                color: Colors.green.shade700,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
