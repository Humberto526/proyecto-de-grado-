import 'package:flutter/material.dart';

import '../models/space.dart';

class SpaceProvider extends ChangeNotifier {
  final List<Space> _spaces = [
    Space(
      id: '1',
      name: 'Académico',
      files: 48,
      color: Colors.blue,
      icon: Icons.school,
      isActive: true,
    ),
    Space(
      id: '2',
      name: 'Laboral',
      files: 27,
      color: Colors.orange,
      icon: Icons.work,
      isActive: false,
    ),
    Space(
      id: '3',
      name: 'Personal',
      files: 32,
      color: Colors.green,
      icon: Icons.person,
      isActive: false,
    ),
  ];

  List<Space> get spaces => _spaces;
}