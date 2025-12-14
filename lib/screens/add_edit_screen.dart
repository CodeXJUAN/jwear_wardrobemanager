import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';
import '../models/prenda_model.dart';
import '../providers/data_provider.dart';

/// Pantalla para añadir una nueva prenda o editar una existente.
class AddEditScreen extends StatefulWidget {
  final Prenda? prenda; // La prenda a editar, o null si se está creando una nueva.

  const AddEditScreen({super.key, this.prenda});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>(); // Clave para el formulario.

  // Controladores para los campos de texto del formulario.
  late TextEditingController _nombreController;
  late TextEditingController _marcaController;
  late TextEditingController _tallaController;
  late TextEditingController _colorController;
  late TextEditingController _precioController;
  late TextEditingController _stockController;
  late TextEditingController _descripcionController;
  late TextEditingController _imagenUrlController;

  /// Determina si la pantalla está en modo de edición.
  bool get isEditing => widget.prenda != null && widget.prenda!.id.isNotEmpty;

  @override
  void initState() {
    super.initState();
    final p = widget.prenda;
    // Inicializa los controladores con los datos de la prenda si se está editando.
    _nombreController = TextEditingController(text: p?.nombre ?? '');
    _marcaController = TextEditingController(text: p?.marca ?? '');
    _tallaController = TextEditingController(text: p?.talla ?? '');
    _colorController = TextEditingController(text: p?.color ?? '');
    _precioController = TextEditingController(text: p?.precio.toString() ?? '');
    _stockController = TextEditingController(text: p?.stock.toString() ?? '');
    _descripcionController = TextEditingController(text: p?.descripcion ?? '');
    _imagenUrlController = TextEditingController(text: p?.imagenUrl ?? '');
  }

  @override
  void dispose() {
    // Libera los recursos de los controladores al destruir el widget.
    _nombreController.dispose();
    _marcaController.dispose();
    _tallaController.dispose();
    _colorController.dispose();
    _precioController.dispose();
    _stockController.dispose();
    _descripcionController.dispose();
    _imagenUrlController.dispose();
    super.dispose();
  }

  /// Guarda los datos del formulario (añade o actualiza la prenda).
  void _saveForm() {
    if (!_formKey.currentState!.validate()) return; // Valida el formulario.

    final provider = Provider.of<DataProvider>(context, listen: false);
    final l = AppLocalizations.of(context)!;
    final prenda = Prenda(
      id: isEditing ? widget.prenda!.id : '', // Mantiene el ID si se edita.
      nombre: _nombreController.text,
      marca: _marcaController.text,
      talla: _tallaController.text,
      color: _colorController.text,
      precio: double.tryParse(_precioController.text) ?? 0.0,
      stock: int.tryParse(_stockController.text) ?? 0,
      descripcion: _descripcionController.text,
      imagenUrl: _imagenUrlController.text,
    );

    if (isEditing) {
      provider.updatePrenda(widget.prenda!.id, prenda);
    } else {
      provider.addPrenda(prenda);
    }

    Navigator.of(context).pop(); // Vuelve a la pantalla anterior.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isEditing ? l.itemUpdated : l.itemAdded),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? l.editItem : l.addItem),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _saveForm),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Campos de texto para los datos de la prenda.
            _buildTextField(
              controller: _nombreController,
              label: '${l.name} *',
              validator: (v) => v!.isEmpty ? l.fieldRequired : null,
            ),
            _buildTextField(controller: _marcaController, label: l.brand),
            _buildTextField(controller: _tallaController, label: l.size),
            _buildTextField(controller: _colorController, label: l.color),
            _buildTextField(
              controller: _precioController,
              label: '${l.price} *',
              keyboardType: TextInputType.number,
              validator: (v) =>
                  v!.isEmpty || double.tryParse(v) == null ? l.invalidNumber : null,
            ),
            _buildTextField(
              controller: _stockController,
              label: '${l.stock} *',
              keyboardType: TextInputType.number,
              validator: (v) =>
                  v!.isEmpty || int.tryParse(v) == null ? l.invalidNumber : null,
            ),
            _buildTextField(
              controller: _descripcionController,
              label: l.description,
              maxLines: 3,
            ),
            _buildTextField(
              controller: _imagenUrlController,
              label: l.imageUrl,
            ),
          ],
        ),
      ),
    );
  }

  /// Widget helper para construir un campo de texto del formulario.
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }
}
