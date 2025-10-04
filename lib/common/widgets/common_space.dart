import 'package:flutter/material.dart';

class VSpace extends StatelessWidget {
  const VSpace({required this.space, super.key});
  final double space;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: space);
  }
}

class HSpace extends StatelessWidget {
  const HSpace({required this.space, super.key});
  final double space;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: space);
  }
}
