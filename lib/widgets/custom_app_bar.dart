import 'package:flutter/material.dart';

/// Un [AppBar] personalizado y reutilizable con un estilo consistente para la aplicación.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title,
      backgroundColor: Colors.black, // Fondo negro.
      foregroundColor: Colors.white, // Color de iconos y texto blanco.
      actions: actions,
    );
  }

  /// Define la altura preferida del AppBar.
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
