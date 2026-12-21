import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/router/app_routes.dart';

class MenuItem {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.icon,
  });
}

const List<MenuItem> appMenuItems = [
  MenuItem(
    title: 'Botones',
    subtitle: 'Varios botoones en Flutter',
    link: AppRoutes.buttons,
    icon: Icons.smart_button_outlined,
  ),
  MenuItem(
    title: 'Tarjetas',
    subtitle: 'Un Contenedor estilizado',
    link: AppRoutes.cards,
    icon: Icons.credit_card,
  ),
  MenuItem(
    title: 'ProgressIndicators',
    subtitle: 'Generales y controlados',
    link: AppRoutes.progress,
    icon: Icons.refresh_rounded,
  ),
  MenuItem(
    title: 'Snackbars & Dialogs',
    subtitle: 'Indicadores en pantalla',
    link: AppRoutes.snackbar,
    icon: Icons.info_outline,
  ),
  MenuItem(
    title: 'Animated Container',
    subtitle: 'Statefull widget',
    link: AppRoutes.animated,
    icon: Icons.check_box_outline_blank_rounded,
  ),
  MenuItem(
    title: 'UI Controls',
    subtitle: 'Una serie de controles',
    link: AppRoutes.uiControls,
    icon: Icons.car_rental_outlined,
  ),
  MenuItem(
    title: 'App Introduction',
    subtitle: 'Tutorial',
    link: AppRoutes.tutorial,
    icon: Icons.accessible_rounded,
  ),
  MenuItem(
    title: 'Infinite Scroll',
    subtitle: 'Infinite Scroll',
    link: AppRoutes.infiniteScroll,
    icon: Icons.list_alt_rounded,
  ),
  MenuItem(
    title: 'Counter',
    subtitle: 'Riverpod',
    link: AppRoutes.counter,
    icon: Icons.plus_one_outlined,
  ),
  MenuItem(
    title: 'Theme Changer',
    subtitle: 'Theme Changer',
    link: AppRoutes.themeChanger,
    icon: Icons.color_lens_outlined,
  ),
];
