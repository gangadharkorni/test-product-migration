import 'package:flutter/material.dart';

class PJCartQuantityBadge extends StatelessWidget {
  const PJCartQuantityBadge({required this.quantity, super.key});

  final int quantity;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      color: Colors.red,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 2),
    ),
    child: Text(
      quantity.toString(),
      style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontWeight: FontWeight.bold),
    ),
  );
}
