import 'package:flutter/material.dart';

import '../../../../shared/widgets/space_card.dart';
import 'create_space_screen.dart';
import 'space_detail_screen.dart';

class SpacesScreen extends StatelessWidget {
  const SpacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final spaces = [
      {
        'name': 'Académico',
        'files': 48,
        'color': Colors.blue,
        'active': true,
      },
      {
        'name': 'Laboral',
        'files': 27,
        'color': Colors.orange,
        'active': false,
      },
      {
        'name': 'Personal',
        'files': 32,
        'color': Colors.green,
        'active': false,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Espacios'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: spaces.length,
        itemBuilder: (context, index) {
          final space = spaces[index];

          return Column(
            children: [
              SpaceCard(
                name: space['name'] as String,
                files: space['files'] as int,
                color: space['color'] as Color,
                isActive: space['active'] as bool,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SpaceDetailScreen(),
                    ),
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.power_settings_new),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateSpaceScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}