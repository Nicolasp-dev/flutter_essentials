import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/menu/menu_items.dart';
import 'package:go_router/go_router.dart';

const double _topNotchBoundary = 35;

class SideMenu extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const SideMenu({super.key, required this.scaffoldKey});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  int navDrawerIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bool hasNotch =
        MediaQuery.of(context).viewPadding.top > _topNotchBoundary;
    final double navDrawerTopPadding = hasNotch ? 0 : 20;

    return NavigationDrawer(
      selectedIndex: navDrawerIndex,
      onDestinationSelected: (index) {
        setState(() => navDrawerIndex = index);

        final menuItem = appMenuItems[index];
        context.push(menuItem.link);
        widget.scaffoldKey.currentState?.closeDrawer();
      },
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(28, navDrawerTopPadding, 16, 10),
          child: const Text('Menu'),
        ),
        for (final item in appMenuItems.sublist(0, 3))
          NavigationDrawerDestination(
            icon: Icon(item.icon),
            label: Text(item.subtitle),
          ),

        const Padding(
          padding: EdgeInsets.fromLTRB(28, 16, 28, 10),
          child: Divider(),
        ),

        const Padding(
          padding: EdgeInsets.fromLTRB(28, 16, 28, 10),
          child: Text('Menus adicionales'),
        ),

        for (final item in appMenuItems.sublist(3))
          NavigationDrawerDestination(
            icon: Icon(item.icon),
            label: Text(item.subtitle),
          ),
      ],
    );
  }
}
