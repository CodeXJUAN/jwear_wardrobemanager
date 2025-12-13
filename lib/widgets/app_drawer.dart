import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';
import 'package:treballfinalflutter/providers/locale_provider.dart';

import '../providers/auth_provider.dart';
import '../screens/personal_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.black),
            child: Center(
              child:
                  Image.asset('assets/images/jwear_logo_white.png', height: 60),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: Text(l.start),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: Text(l.personalInfo),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PersonalScreen()),
              );
            },
          ),
          const Divider(),
          _buildLanguageMenu(context, l),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(l.logout),
            onTap: () {
              Provider.of<AuthProvider>(context, listen: false).signOut();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/login', (route) => false);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageMenu(BuildContext context, AppLocalizations l) {
    return ExpansionTile(
      leading: const Icon(Icons.language),
      title: Text(l.language),
      children: [
        ListTile(
          title: Text(l.spanish),
          onTap: () {
            Provider.of<LocaleProvider>(context, listen: false)
                .setLocale(const Locale('es'));
            Navigator.pop(context);
          },
        ),
        ListTile(
          title: Text(l.catalan),
          onTap: () {
            Provider.of<LocaleProvider>(context, listen: false)
                .setLocale(const Locale('ca'));
            Navigator.pop(context);
          },
        ),
        ListTile(
          title: Text(l.english),
          onTap: () {
            Provider.of<LocaleProvider>(context, listen: false)
                .setLocale(const Locale('en'));
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}

