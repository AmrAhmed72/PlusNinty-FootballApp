import 'package:flutter/material.dart';
import 'package:football/config/palette.dart';
import 'package:theme_mode_handler/theme_mode_handler.dart';

class SliverCustomAppBar extends StatelessWidget {

  final String? title;
  final String? flexibleTitle;
  final Widget? flexibleBackground;
  final Widget? trailing;
  final IconData? iconLeading;
  final VoidCallback? onLeadingTap;

  const SliverCustomAppBar({super.key, this.title, this.flexibleTitle, this.flexibleBackground, this.trailing, this.iconLeading, this.onLeadingTap});

  @override
  Widget build(BuildContext context) {
    final themeMode = ThemeModeHandler.of(context)?.themeMode ?? ThemeMode.light;
    return SliverAppBar(
      floating: true,
      pinned: title != null ? true : false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      iconTheme: IconThemeData(),
      actions: trailing != null ? [trailing!] : null,
      centerTitle: false,
      expandedHeight: (flexibleTitle != null || flexibleBackground != null) ? 180.0 : 0.0,
      title: title != null ? Text(title!, style: TextStyle(fontWeight: FontWeight.bold, color: Palette.appBarTitleColor(themeMode)),) : SizedBox.shrink(),
      leading: iconLeading != null ? InkWell(child: Icon(iconLeading, size: 20.0), onTap: onLeadingTap): SizedBox.shrink(),
      flexibleSpace: (flexibleTitle != null || flexibleBackground != null) ? FlexibleSpaceBar(
        titlePadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        centerTitle: false,
        title: flexibleTitle != null 
          ? Text(flexibleTitle!, style: TextStyle(
              fontSize: 25.0,
              letterSpacing: -1,
              color: Palette.appBarTitleColor(themeMode),
              fontWeight: FontWeight.bold))
          : null,
        background: flexibleBackground,
      ): SizedBox.shrink(),
    );
  }
}
