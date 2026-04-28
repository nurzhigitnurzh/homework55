import 'package:flutter/material.dart';
import '../pages/contacts_page.dart';
import '../pages/calls_page.dart';   

class AppDrawer extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const AppDrawer({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF2AABEE)),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFF2AABEE), size: 40),
            ),
            accountName: const Text('Нуржигит'),
            accountEmail: const Text('+996 123 123 123'),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Контакты'),
            onTap: () {
              Navigator.pop(context); 
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactsPage()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.call),
            title: const Text('Звонки'),
            onTap: () {
              Navigator.pop(context); // Закрываем меню
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CallsPage()));
            },
          ),
          const Divider(),
          SwitchListTile(
            secondary: Icon(themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode),
            title: const Text('Ночной режим'),
            value: themeMode == ThemeMode.dark,
            onChanged: (val) => onToggleTheme(),
          ),
        ],
      ),
    );
  }
}