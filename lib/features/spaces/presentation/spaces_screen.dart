import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/providers/space_provider.dart';
import '../../../../shared/widgets/space_card.dart';
import 'create_space_screen.dart';
import 'space_detail_screen.dart';

class SpacesScreen extends StatelessWidget {
  const SpacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final spaces = context.watch<SpaceProvider>().spaces;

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
                name: space.name,
                files: space.files,
                color: space.color,
                isActive: space.isActive,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SpaceDetailScreen(
                        spaceName: space.name,
                      ),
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
                    onPressed: () {
                      context
                          .read<SpaceProvider>()
                          .deleteSpace(space.id);
                    },
                  ),

                  IconButton(
                    icon: Icon(
                      Icons.power_settings_new,
                      color: space.isActive
                          ? Colors.green
                          : null,
                    ),
                    onPressed: () {
                      context
                          .read<SpaceProvider>()
                          .activateSpace(space.id);
                    },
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