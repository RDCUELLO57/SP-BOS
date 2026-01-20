import 'package:flutter/material.dart';
import 'package:spbos/common/utils.dart';

class CommonHomeItem extends StatelessWidget {
  const CommonHomeItem({
    required this.section,
    required this.onTap,
    this.aspectRatio = 1,
    super.key,
  });

  final HomeSection section;
  final VoidCallback? onTap;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: onTap != null ? section.colors[1] : Colors.grey[800]!,
            offset: const Offset(0, 30),
            blurRadius: 30,
            spreadRadius: -15,
          ),
        ],
      ),
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: ClipRSuperellipse(
          borderRadius: BorderRadius.circular(30),
          child: InkResponse(
            onTap: onTap,
            borderRadius: BorderRadius.circular(30),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: onTap != null
                      ? section.colors
                      : [Colors.grey, Colors.grey],
                  begin: .topLeft,
                  end: .bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: .min,
                  children: [
                    Icon(
                      section.icon,
                      size: 40,
                      color: onTap != null ? Colors.white : Colors.black,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      section.title,
                      textAlign: .center,
                      style: TextStyle(
                        fontSize: 15,
                        color: onTap != null ? Colors.white : Colors.black,
                        fontWeight: .bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
