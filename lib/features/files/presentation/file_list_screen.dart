import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/providers/file_provider.dart';

class FileListScreen extends StatelessWidget {
  final String sourceName;

  const FileListScreen({
    super.key,
    required this.sourceName,
  });

  @override
  Widget build(BuildContext context) {
    final allFiles = context.watch<FileProvider>().files;

    final files = allFiles
        .where((file) => file.source == sourceName)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(sourceName),
      ),
      body: files.isEmpty
          ? const Center(
              child: Text(
                'No hay archivos',
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: files.length,
              itemBuilder: (context, index) {
                final file = files[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(
                      file.icon,
                      size: 32,
                    ),
                    title: Text(
                      file.name,
                    ),
                    subtitle: Text(
                      file.size,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        context
                            .read<FileProvider>()
                            .deleteFile(file.id);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}