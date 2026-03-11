import 'package:flutter/material.dart';
import 'package:tstore/core/utils/device/device_utility.dart';
import 'package:tstore/core/utils/helpers/helper_functions.dart';
import 'package:tstore/utils/constants/colors.dart';

class TTabBar extends StatelessWidget implements PreferredSizeWidget {
  const TTabBar({
    super.key,
    required this.tabs,
  });

  final List<Widget> tabs;
  @override
  Widget build(BuildContext context) {
    return TabBar(
      isScrollable: true,
      indicatorColor: TColors.primary,
      unselectedLabelColor: TColors.darkGrey,
      labelColor:
          THelperFunctions.isDarkMode(context) ? Colors.white : TColors.primary,
      tabs: tabs,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());
}
