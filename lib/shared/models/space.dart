import 'package:flutter/material.dart';

class Space {
  final String id;
  final String name;
  final int files;
  final Color color;
  final IconData icon;
  final bool isActive;

  const Space({
    required this.id,
    required this.name,
    required this.files,
    required this.color,
    required this.icon,
    required this.isActive,
  });

  Space copyWith({
    String? id,
    String? name,
    int? files,
    Color? color,
    IconData? icon,
    bool? isActive,
  }) {
    return Space(
      id: id ?? this.id,
      name: name ?? this.name,
      files: files ?? this.files,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      isActive: isActive ?? this.isActive,
    );
  }
}