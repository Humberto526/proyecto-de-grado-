import 'package:flutter/material.dart';

class FileModel {
  final String id;
  final String name;
  final String size;
  final DateTime date;

  final String type;
  final String source;

  final String category;

  final String spaceId;

  final IconData icon;

  const FileModel({
    required this.id,
    required this.name,
    required this.size,
    required this.date,
    required this.type,
    required this.source,
    required this.category,
    required this.spaceId,
    required this.icon,
  });
}