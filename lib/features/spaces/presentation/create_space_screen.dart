import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/models/space.dart';
import '../../../../shared/providers/space_provider.dart';

class CreateSpaceScreen extends StatefulWidget {
  const CreateSpaceScreen({super.key});

  @override
  State<CreateSpaceScreen> createState() => _CreateSpaceScreenState();
}

class _CreateSpaceScreenState extends State<CreateSpaceScreen> {
  final TextEditingController nameController = TextEditingController();

  Color selectedColor = Colors.blue;
  IconData selectedIcon = Icons.folder;

  final List<Color> colors = [
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.red,
    Colors.teal,
  ];

  final List<IconData> icons = [
    Icons.school,
    Icons.work,
    Icons.person,
    Icons.folder,
    Icons.book,
    Icons.computer,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear Espacio'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nombre del espacio',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: 'Ejemplo: Académico',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Selecciona un color',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: colors.map((color) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedColor = color;
                    });
                  },
                  child: CircleAvatar(
                    backgroundColor: color,
                    radius: selectedColor == color ? 24 : 20,
                    child: selectedColor == color
                        ? const Icon(
                            Icons.check,
                            color: Colors.white,
                          )
                        : null,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            const Text(
              'Selecciona un icono',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: icons.map((icon) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIcon = icon;
                    });
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: selectedIcon == icon
                          ? selectedColor.withValues(alpha: 0.2)
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      icon,
                      color: selectedColor,
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: selectedColor,
                  child: Icon(
                    selectedIcon,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  nameController.text.isEmpty
                      ? 'Vista previa'
                      : nameController.text,
                ),
                subtitle: const Text('Nuevo espacio'),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                ),
                onPressed: () {
                  if (nameController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Ingresa un nombre para el espacio',
                        ),
                      ),
                    );
                    return;
                  }

                  final newSpace = Space(
                    id: DateTime.now()
                        .millisecondsSinceEpoch
                        .toString(),
                    name: nameController.text.trim(),
                    files: 0,
                    color: selectedColor,
                    icon: selectedIcon,
                    isActive: false,
                  );

                  context
                      .read<SpaceProvider>()
                      .addSpace(newSpace);

                  Navigator.pop(context);
                },
                child: const Text(
                  'Crear Espacio',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}