import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';
import 'package:treballfinalflutter/models/prenda_model.dart';
import 'package:treballfinalflutter/screens/add_edit_screen.dart';
import '../providers/data_provider.dart';
import 'detail_screen.dart';

/// Pantalla para escanear códigos QR.
class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final MobileScannerController cameraController = MobileScannerController();
  bool _isProcessing = false; // Flag para evitar procesar el mismo QR múltiples veces.

  /// Se llama cuando se detecta un código QR.
  void _onDetect(BarcodeCapture capture) {
    if (_isProcessing) return;

    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;

    setState(() => _isProcessing = true);
    final l = AppLocalizations.of(context)!;
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    final String? code = barcodes.first.rawValue?.trim();
    if (code != null) {
      // Caso 1: El QR contiene datos JSON para una nueva prenda.
      if (code.startsWith('{') && code.endsWith('}')) {
        try {
          final prendaMap = jsonDecode(code) as Map<String, dynamic>;
          final prenda = Prenda.fromMap(prendaMap, ''); // El ID se generará al guardar.
          
          navigator.pop();
          navigator.push(
            MaterialPageRoute(builder: (_) => AddEditScreen(prenda: prenda)),
          );
        } catch (e) {
          // El QR parecía JSON pero no se pudo decodificar.
          scaffoldMessenger.showSnackBar(SnackBar(content: Text(l.invalidQrCode)));
          setState(() => _isProcessing = false);
        }
      }
      // Caso 2: El QR contiene un ID para buscar una prenda existente.
      else {
        final provider = Provider.of<DataProvider>(context, listen: false);
        final prenda = provider.items.where((p) => p.id == code).firstOrNull;

        if (prenda != null) {
          navigator.pop();
          navigator.push(
            MaterialPageRoute(builder: (_) => DetailScreen(prenda: prenda)),
          );
        } else {
          // No era JSON y no se encontró el ID.
          scaffoldMessenger.showSnackBar(SnackBar(content: Text(l.itemNotFound)));
          setState(() => _isProcessing = false);
        }
      }
    } else {
      setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.scanQR),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.flip_camera_ios),
            onPressed: () => cameraController.switchCamera(),
            tooltip: l.flipCamera,
          ),
        ],
      ),
      body: MobileScanner(controller: cameraController, onDetect: _onDetect),
    );
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}
