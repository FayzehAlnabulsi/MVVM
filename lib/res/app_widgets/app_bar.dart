import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:from_ingredients_to_recipe/res/app_widgets/app_text.dart';

class AppCustomBar extends StatelessWidget implements PreferredSizeWidget {
  final String? text;
  final Color? backgroundColor;
  final bool centerText;
  final Widget? leading;

  const AppCustomBar({
    super.key,
    this.text,
    this.backgroundColor,
    this.centerText = true,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: AppText(text: text ?? ''),
      backgroundColor: backgroundColor,
      centerTitle: centerText,
      automaticallyImplyLeading: false,
      leading: leading,

    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
