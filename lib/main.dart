import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';
import 'shared/providers/file_provider.dart';
import 'shared/providers/space_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SpaceProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => FileProvider(),
        ),
      ],
      child: const EspaciosApp(),
    ),
  );
}