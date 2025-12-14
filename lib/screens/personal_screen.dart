import 'package:flutter/material.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';

import '../widgets/app_drawer.dart';
import '../widgets/custom_app_bar.dart';

/// Pantalla que muestra la información personal y de la aplicación.
class PersonalScreen extends StatelessWidget {
  const PersonalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: CustomAppBar(
        title: Text(l.personalInfo),
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar de perfil.
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.black,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
            ),
            const SizedBox(height: 40),
            // Tarjetas de información.
            _buildInfoCard(
              icon: Icons.person,
              title: l.name,
              content: l.myName,
              context: context,
            ),
            _buildInfoCard(
              icon: Icons.phone_android,
              title: l.appName,
              content: l.appTitle,
              context: context,
            ),
            _buildInfoCard(
              icon: Icons.star,
              title: l.appRating,
              content: l.appDescription,
              context: context,
            ),
          ],
        ),
      ),
    );
  }

  /// Widget helper para construir una tarjeta de información con icono, título y contenido.
  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String content,
    required BuildContext context,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      color: Theme.of(context).cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.white70),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(content, style: const TextStyle(fontSize: 16, height: 1.4)),
          ],
        ),
      ),
    );
  }
}
