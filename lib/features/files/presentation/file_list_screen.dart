import 'package:flutter/material.dart';

class FileListScreen extends StatelessWidget {
  const FileListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final files = [
      {
        'name': 'Informe.pdf',
        'size': '2.5 MB',
        'date': '20/06/2025',
        'icon': Icons.picture_as_pdf,
      },
      {
        'name': 'Tesis.docx',
        'size': '1.8 MB',
        'date': '18/06/2025',
        'icon': Icons.description,
      },
      {
        'name': 'Resumen.docx',
        'size': '900 KB',
        'date': '15/06/2025',
        'icon': Icons.description,
      },
      {
        'name': 'Notas.pdf',
        'size': '700 KB',
        'date': '12/06/2025',
        'icon': Icons.picture_as_pdf,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('WhatsApp'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: files.length,
        itemBuilder: (context, index) {
          final file = files[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                file['icon'] as IconData,
                size: 32,
              ),
              title: Text(
                file['name'] as String,
              ),
              subtitle: Text(
                '${file['size']} • ${file['date']}',
              ),
              trailing: const Icon(Icons.more_vert),
            ),
          );
        },
      ),
    );
  }
}