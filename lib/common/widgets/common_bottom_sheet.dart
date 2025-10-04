import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:spbos/common/widgets/common_space.dart';

class CommonBottomSheet extends StatelessWidget {
  const CommonBottomSheet({required this.actions, this.title, super.key});

  final String? title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const HSpace(space: 50),
            if (title != null)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(top: 18),
                  child: Center(
                    child: Text(
                      title!,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(top: 20, right: 10),
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
        if (context.isLandscape)
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const VSpace(space: 10),
                  ...actions,
                  const VSpace(space: 10),
                ],
              ),
            ),
          )
        else
          SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const VSpace(space: 10),
                ...actions,
                const VSpace(space: 10),
              ],
            ),
          ),
      ],
    );
  }
}

class CommonSheetItem extends StatelessWidget {
  const CommonSheetItem({
    required this.title,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(title),
      leading: Icon(icon),
    );
  }
}
