import 'package:flutter/material.dart';

class TrinityAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const TrinityAppBar({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      title: Row(
        children: [
          Image.asset(
            'assets/trinity_logo.png',
            height: 32,
          ),
          const SizedBox(width: 12),
          Text(title),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
