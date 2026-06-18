import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/providers/file_provider.dart';
import '../../files/presentation/file_list_screen.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryName;

  const CategoryScreen({
    super.key,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    final fileProvider = context.watch<FileProvider>();

    final sources = [
      {
        'name': 'WhatsApp',
        'icon': Icons.chat,
        'files': fileProvider.getFilesBySource('WhatsApp'),
      },
      {
        'name': 'Chrome',
        'icon': Icons.language,
        'files': fileProvider.getFilesBySource('Chrome'),
      },
      {
        'name': 'Gmail',
        'icon': Icons.mail,
        'files': fileProvider.getFilesBySource('Gmail'),
      },
      {
        'name': 'Telegram',
        'icon': Icons.send,
        'files': fileProvider.getFilesBySource('Telegram'),
      },
      {
        'name': 'Drive',
        'icon': Icons.cloud,
        'files': fileProvider.getFilesBySource('Drive'),
      },
      {
        'name': 'Bluetooth',
        'icon': Icons.bluetooth,
        'files': fileProvider.getFilesBySource('Bluetooth'),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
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
                    builder: (_) => FileListScreen(
                      sourceName: source['name'] as String,
                    ),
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