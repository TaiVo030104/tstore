import 'package:flutter/material.dart';
import 'package:tstore/utils/constants/colors.dart';

class TSettingsMenuTile extends StatelessWidget {
  const TSettingsMenuTile(
      {super.key,
      required this.icon,
      required this.title,
      required this.subTitle,
      this.trailing,
      this.onTap});
  final IconData icon;
  final String title, subTitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 28, color: Colors.white),
      title: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .headlineMedium!
            .apply(color: Colors.white),
      ),
      subtitle: Text(subTitle,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .apply(color: TColors.white)),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
