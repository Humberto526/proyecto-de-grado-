import 'package:flutter/material.dart';

import '../../categories/presentation/category_screen.dart';

class SpaceDetailScreen extends StatelessWidget {
  const SpaceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'name': 'Documentos',
        'icon': Icons.description,
        'count': 12,
      },
      {
        'name': 'Imágenes',
        'icon': Icons.image,
        'count': 34,
      },
      {
        'name': 'Videos',
        'icon': Icons.videocam,
        'count': 6,
      },
      {
        'name': 'Audios',
        'icon': Icons.audiotrack,
        'count': 2,
      },
      {
        'name': 'Descargas',
        'icon': Icons.download,
        'count': 8,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Académico'),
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
                    builder: (_) => const CategoryScreen(),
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