import 'package:flutter/material.dart';

class SpaceModel {
  final String id;
  final String name;
  final Color color;
  final bool isActive;
  final int filesCount;

  SpaceModel({
    required this.id,
    required this.name,
    required this.color,
    this.isActive = false,
    this.filesCount = 0,
  });

  SpaceModel copyWith({
    String? id,
    String? name,
    Color? color,
    bool? isActive,
    int? filesCount,
  }) {
    return SpaceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      isActive: isActive ?? this.isActive,
      filesCount: filesCount ?? this.filesCount,
    );
  }
}