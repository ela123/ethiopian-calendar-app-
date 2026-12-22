import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showMenuButton;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onThemeToggle;

  const CustomAppBar({
    super.key,
    this.title = 'Home',
    this.showMenuButton = false,
    this.onMenuPressed,
    this.onThemeToggle,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromARGB(27, 78, 75, 73),
      centerTitle: true,
      leading: showMenuButton
          ? IconButton(
              onPressed: onMenuPressed ?? () {},
              icon: const Icon(
                Icons.menu,
                size: 30,
              ),
            )
          : null,
      title: Text(
        title,
        style: const TextStyle(fontSize: 35, fontFamily: 'Samantha'),
      ),
      actions: [
        IconButton(
          onPressed: onThemeToggle ?? () {},
          icon: const Icon(
            Icons.dark_mode_sharp,
            size: 30,
          ),
        ),
      ],
    );
  }
}
