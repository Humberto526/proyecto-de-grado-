import 'package:flutter/material.dart';

class Source {
  final String id;
  final String name;
  final IconData icon;
  final int fileCount;

  const Source({
    required this.id,
    required this.name,
    required this.icon,
    required this.fileCount,
  });
}