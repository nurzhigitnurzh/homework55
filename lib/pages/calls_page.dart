import 'package:flutter/material.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> calls = [
      {'name': 'Мама', 'date': 'Сегодня', 'incoming': true},
      {'name': 'Алексей', 'date': 'Вчера', 'incoming': false},
      {'name': 'Мария', 'date': '20 мая', 'incoming': true},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Звонки'),
      ),
      body: ListView.builder(
        itemCount: calls.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(calls[index]['name'][0]),
            ),
            title: Text(calls[index]['name']),
            subtitle: Text(calls[index]['date']),
            trailing: Icon(
              calls[index]['incoming'] ? Icons.call_received : Icons.call_made,
              color: Colors.green,
            ),
          );
        },
      ),
    );
  }
}