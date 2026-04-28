import 'package:flutter/material.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> contacts = [
      {'name': 'Алексей', 'status': 'в сети'},
      {'name': 'Мария', 'status': 'в сети'},
      {'name': 'Данияр', 'status': 'в сети'},
      {'name': 'Айдана', 'status': 'в сети'},
      {'name': 'Flutter Teacher', 'status': 'в сети'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Контакты'),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(contacts[index]['name']![0]),
            ),
            title: Text(contacts[index]['name']!),
            subtitle: Text(
              contacts[index]['status']!,
              style: const TextStyle(color: Colors.blue),
            ),
          );
        },
      ),
    );
  }
}