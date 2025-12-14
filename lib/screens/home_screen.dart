import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/providers/auth_provider.dart';
import '../providers/data_provider.dart';
import '../widgets/prenda_card.dart';
import 'add_edit_screen.dart';
import 'detail_screen.dart';
import '../widgets/app_drawer.dart';
import 'scanner_screen.dart';
import '../widgets/custom_app_bar.dart';

/// Pantalla principal de la aplicación.
///
/// Muestra una lista de prendas y permite la navegación a otras pantallas.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Image.asset('assets/images/jwear_logo_white.png', height: 32),
        actions: [
          // Botón para abrir la pantalla del escáner QR.
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ScannerScreen()),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(), // Menú lateral de navegación.
      body: Consumer<DataProvider>(
         // Consumer para reconstruir la lista cuando los datos cambien.
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.items.length,
            itemBuilder: (context, index) {
              final prenda = provider.items[index];
              return PrendaCard(
                prenda: prenda,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(prenda: prenda),
                  ),
                ),
              );
            },
          );
        },
      ),
      // Botón flotante para añadir nuevas prendas (solo visible para usuarios logueados).      
      floatingActionButton: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          // Solo mostrar si está logueado
          if (!auth.isUserLogged) return const SizedBox(); // Oculto si no está logueado.

          return FloatingActionButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddEditScreen()),
            ),
            backgroundColor: Colors.black,
            child: const Icon(Icons.add, color: Colors.white),
          );
        },
      ),
    );
  }
}