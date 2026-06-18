import 'package:flutter/material.dart';

class FileItem {
  final String id;
  final String name;
  final String size;
  final DateTime date;
  final IconData icon;

  const FileItem({
    required this.id,
    required this.name,
    required this.size,
    required this.date,
    required this.icon,
  });
}