import 'package:flutter/material.dart';

import '../../files/presentation/file_list_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sources = [
      {
        'name': 'WhatsApp',
        'icon': Icons.chat,
        'files': 15,
      },
      {
        'name': 'Chrome',
        'icon': Icons.language,
        'files': 8,
      },
      {
        'name': 'Gmail',
        'icon': Icons.mail,
        'files': 4,
      },
      {
        'name': 'Telegram',
        'icon': Icons.send,
        'files': 12,
      },
      {
        'name': 'Drive',
        'icon': Icons.cloud,
        'files': 6,
      },
      {
        'name': 'Bluetooth',
        'icon': Icons.bluetooth,
        'files': 2,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Documentos'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: sources.length,
        itemBuilder: (context, index) {
          final source = sources[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                source['icon'] as IconData,
                size: 30,
              ),
              title: Text(
                source['name'] as String,
              ),
              subtitle: Text(
                '${source['files']} archivos',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 18,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FileListScreen(),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}