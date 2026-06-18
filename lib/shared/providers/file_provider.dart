import 'package:flutter/material.dart';

import '../models/file_model.dart';

class FileProvider extends ChangeNotifier {
  final List<FileModel> _files = [
    FileModel(
      id: '1',
      name: 'Informe.pdf',
      size: '2.5 MB',
      date: DateTime.now(),
      type: 'pdf',
      source: 'WhatsApp',
      category: 'Documentos',
      spaceId: '1',
      icon: Icons.picture_as_pdf,
    ),
    FileModel(
      id: '2',
      name: 'Tesis.docx',
      size: '1.8 MB',
      date: DateTime.now(),
      type: 'docx',
      source: 'WhatsApp',
      category: 'Documentos',
      spaceId: '1',
      icon: Icons.description,
    ),
    FileModel(
      id: '3',
      name: 'Foto.jpg',
      size: '3.2 MB',
      date: DateTime.now(),
      type: 'jpg',
      source: 'Instagram',
      category: 'Imágenes',
      spaceId: '3',
      icon: Icons.image,
    ),
  ];

  List<FileModel> get files => _files;

  void addFile(FileModel file) {
    _files.add(file);
    notifyListeners();
  }

  void deleteFile(String id) {
    _files.removeWhere((file) => file.id == id);
    notifyListeners();
  }

  int getFilesBySource(String source) {
    return _files.where((file) => file.source == source).length;
  }

  int getFilesByCategory(String category) {
    return _files.where((file) => file.category == category).length;
  }

  int getFilesBySpace(String spaceId) {
    return _files.where((file) => file.spaceId == spaceId).length;
  }
}