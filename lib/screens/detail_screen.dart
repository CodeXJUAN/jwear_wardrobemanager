import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';
import 'package:treballfinalflutter/providers/auth_provider.dart';
import '../models/prenda_model.dart';
import '../providers/data_provider.dart';
import 'add_edit_screen.dart';

class DetailScreen extends StatelessWidget {
  final Prenda prenda;

  const DetailScreen({super.key, required this.prenda});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(prenda.nombre),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: authProvider.isUserLogged
            ? [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddEditScreen(prenda: prenda),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _showDeleteDialog(context, prenda, l),
                ),
              ]
            : null,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen
            _buildImageHeader(),

            // Información
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildInfoSection(l),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageHeader() {
    return Container(
      width: double.infinity,
      height: 300,
      color: Colors.grey.shade800,
      child: prenda.imagenUrl.isEmpty
          ? Icon(Icons.checkroom, size: 120, color: Colors.grey.shade600)
          : Image.network(
              prenda.imagenUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.error,
                    size: 120, color: Colors.grey.shade600);
              },
            ),
    );
  }

  Widget _buildInfoSection(AppLocalizations l) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          prenda.nombre,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          '€${prenda.precio.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 24,
            color: Colors.green.shade400,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildDetailRow(l.brand, prenda.marca),
        _buildDetailRow(l.size, prenda.talla),
        _buildDetailRow(l.color, prenda.color),
        _buildDetailRow(l.stock, '${prenda.stock} ${l.units}'),
        const SizedBox(height: 16),
        Text(
          l.description,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          prenda.descripcion,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  void _showDeleteDialog(
      BuildContext context, Prenda prenda, AppLocalizations l) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.confirmDeletion),
        content: Text(l.confirmDelete),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () {
              Provider.of<DataProvider>(
                context,
                listen: false,
              ).removePrenda(prenda.id);
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l.itemDeleted)));
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l.delete),
          ),
        ],
      ),
    );
  }
}
