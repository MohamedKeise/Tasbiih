import 'package:flutter/material.dart';
import '../models/dhikr.dart';

class DhikrCard extends StatelessWidget {
  final Dhikr dhikr;
  final bool active;
  final VoidCallback? onTap;
  const DhikrCard({super.key, required this.dhikr, this.active = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(dhikr.name),
        subtitle: Text('Target: ${dhikr.target}'),
        trailing: active ? const Icon(Icons.check_circle, color: Colors.green) : null,
        onTap: onTap,
      ),
    );
  }
}
