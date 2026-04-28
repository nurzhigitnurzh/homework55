import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class ChatListPage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const ChatListPage({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> chats = [
      {'name': 'Алексей', 'msg': 'Привет! Как дела?', 'time': '12:30', 'initial': 'А'},
      {'name': 'Flutter Group', 'msg': 'Новое задание 🧑‍💻', 'time': '11:15', 'initial': 'F'},
      {'name': 'Мама', 'msg': 'Позвони мне', 'time': '10:02', 'initial': 'М'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Telegram')),
      drawer: AppDrawer(onToggleTheme: onToggleTheme, themeMode: themeMode),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (_, __) => const Divider(indent: 70),
        itemBuilder: (context, i) => ListTile(
          leading: CircleAvatar(child: Text(chats[i]['initial']!)),
          title: Text(chats[i]['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(chats[i]['msg']!),
          trailing: Text(chats[i]['time']!),
        ),
      ),
    );
  }
}