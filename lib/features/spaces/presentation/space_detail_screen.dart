import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/providers/file_provider.dart';
import '../../categories/presentation/category_screen.dart';

class SpaceDetailScreen extends StatelessWidget {
  final String spaceName;

  const SpaceDetailScreen({
    super.key,
    required this.spaceName,
  });

  @override
  Widget build(BuildContext context) {
    final fileProvider = context.watch<FileProvider>();

    final categories = [
      {
        'name': 'Documentos',
        'icon': Icons.description,
        'count': fileProvider.getFilesByCategory('Documentos'),
      },
      {
        'name': 'Imágenes',
        'icon': Icons.image,
        'count': fileProvider.getFilesByCategory('Imágenes'),
      },
      {
        'name': 'Videos',
        'icon': Icons.videocam,
        'count': fileProvider.getFilesByCategory('Videos'),
      },
      {
        'name': 'Audios',
        'icon': Icons.audiotrack,
        'count': fileProvider.getFilesByCategory('Audios'),
      },
      {
        'name': 'Descargas',
        'icon': Icons.download,
        'count': fileProvider.getFilesByCategory('Descargas'),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(spaceName),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                category['icon'] as IconData,
                size: 30,
              ),
              title: Text(
                category['name'] as String,
              ),
              subtitle: Text(
                '${category['count']} archivos',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 18,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CategoryScreen(
                      categoryName: category['name'] as String,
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