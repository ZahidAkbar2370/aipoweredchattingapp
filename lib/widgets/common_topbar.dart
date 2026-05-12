import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class CommonTopBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final bool hideLeading;

  final VoidCallback? onProfileTap;
  final VoidCallback? onBack;

  const CommonTopBar({
    super.key,
    required this.title,
    this.showBack = false,
    this.hideLeading = false,
    this.onProfileTap,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      centerTitle: false,

      leading: hideLeading
          ? null
          : showBack
              ? IconButton(
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back),
                  color: Colors.white,
                )
              : const SizedBox.shrink(),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),

      actions: [
        GestureDetector(
          onTap: onProfileTap,
          child: const Padding(
            padding: EdgeInsets.only(right: 15),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage(
                "assets/user.png",
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight);
}