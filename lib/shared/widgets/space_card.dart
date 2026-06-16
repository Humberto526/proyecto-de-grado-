import 'package:flutter/material.dart';

class SpaceCard extends StatelessWidget {
  final String name;
  final int files;
  final Color color;
  final bool isActive;
  final VoidCallback? onTap;

  const SpaceCard({
    super.key,
    required this.name,
    required this.files,
    required this.color,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: color,
          child: const Icon(
            Icons.folder,
            color: Colors.white,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text('$files archivos'),
        trailing: isActive
            ? const Chip(
                label: Text('Activo'),
              )
            : const Icon(
                Icons.arrow_forward_ios,
                size: 18,
              ),
      ),
    );
  }
}