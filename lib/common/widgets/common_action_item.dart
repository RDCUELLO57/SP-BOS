import 'package:flutter/material.dart';
import 'package:spbos/common/widgets/common_space.dart';

class ItemActionButton extends StatelessWidget {
  const ItemActionButton({
    required this.icon,
    required this.onChange,
    this.space = 20,
    super.key,
  });

  final IconData icon;
  final VoidCallback onChange;
  final double space;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        HSpace(space: space),
        IconButton(
          onPressed: onChange,
          style: IconButton.styleFrom(
            backgroundColor: Colors.grey[800],
            iconSize: 30,
            padding: const EdgeInsets.all(16),
            shape: const CircleBorder(),
          ),
          icon: Icon(icon),
        ),
      ],
    );
  }
}
