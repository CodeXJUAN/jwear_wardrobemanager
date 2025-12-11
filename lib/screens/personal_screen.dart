import 'package:flutter/material.dart';

class PersonalScreen extends StatelessWidget {
  const PersonalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Información Personal'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.black,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
            ),
            const SizedBox(height: 40),

            _buildInfoCard(
              icon: Icons.person,
              title: 'Nombre',
              content: 'Juan Manuel López Arrieta',
            ),

            _buildInfoCard(
              icon: Icons.phone_android,
              title: 'Nombre de la Aplicación',
              content: 'JWEAR - E-commerce App',
            ),

            _buildInfoCard(
              icon: Icons.star,
              title: 'Valoración del Desarrollo Android',
              content:
                  'Esta aplicación fue desarrollada como proyecto final '
                  'para la asignatura de Desarrollo de Aplicaciones Móviles. '
                  'El desarrollo en Flutter ha sido una experiencia muy '
                  'enriquecedora que me ha permitido aprender sobre gestión '
                  'de estado, navegación, persistencia de datos y diseño de '
                  'interfaces móviles.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.white),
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
