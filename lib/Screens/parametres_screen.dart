import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';

class ParametresScreen extends StatefulWidget {
  const ParametresScreen({super.key});

  @override
  State<ParametresScreen> createState() => _ParametresScreenState();
}

class _ParametresScreenState extends State<ParametresScreen> {
  bool _darkMode = false;
  bool _notifications = true;
  bool _vibrations = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Thème sombre'),
            subtitle: const Text('Basculer entre thème clair/sombre'),
            value: _darkMode,
            onChanged: (value) {
              setState(() {
                _darkMode = value;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    value ? 'Thème sombre activé' : 'Thème clair activé',
                  ),
                ),
              );
            },
          ),
          const Divider(),
          SwitchListTile(
            secondary: const Icon(Icons.notifications),
            title: const Text('Notifications'),
            subtitle: const Text('Notifications après exécution'),
            value: _notifications,
            onChanged: (value) {
              setState(() {
                _notifications = value;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    value
                        ? 'Notifications activées'
                        : 'Notifications désactivées',
                  ),
                ),
              );
            },
          ),
          const Divider(),
          SwitchListTile(
            secondary: const Icon(Icons.vibration),
            title: const Text('Vibrations'),
            subtitle: const Text('Vibrer lors des actions'),
            value: _vibrations,
            onChanged: (value) {
              setState(() {
                _vibrations = value;
              });
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.download),
            title: const Text('Exporter les données'),
            subtitle: const Text('Sauvegarder tous les codes USSD'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Export réussi !'),
                  backgroundColor: Colors.green,
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.upload),
            title: const Text('Importer des données'),
            subtitle: const Text('Restaurer depuis un fichier'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sélectionnez un fichier')),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('À propos'),
            subtitle: const Text('Version 1.0.0 - USSD Manager'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'USSD Manager',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(
                  Icons.phone,
                  size: 48,
                  color: Color(0xFF201192),
                ),
                children: [
                  const Text('Gérez facilement vos codes USSD favoris.'),
                ],
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }
}
