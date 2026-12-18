import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/router/app_routes.dart';

class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon,
  });
}

const List<MenuItem> appMenuItems = [
  MenuItem(
    title: 'Botones',
    subTitle: 'Varios botoones en Flutter',
    link: AppRoutes.buttons,
    icon: Icons.smart_button_outlined,
  ),
  MenuItem(
    title: 'Tarjetas',
    subTitle: 'Un Contenedor estilizado',
    link: AppRoutes.cards,
    icon: Icons.credit_card,
  ),
  MenuItem(
    title: 'ProgressIndicators',
    subTitle: 'Generales y controlados',
    link: AppRoutes.progress,
    icon: Icons.refresh_rounded,
  ),
  MenuItem(
    title: 'Snackbars & Dialogs',
    subTitle: 'Indicadores en pantalla',
    link: AppRoutes.snackbar,
    icon: Icons.info_outline,
  ),
  MenuItem(
    title: 'Animated Container',
    subTitle: 'Statefull widget',
    link: AppRoutes.animated,
    icon: Icons.check_box_outline_blank_rounded,
  ),
  MenuItem(
    title: 'UI Controls',
    subTitle: 'Una serie de controles',
    link: AppRoutes.uiControls,
    icon: Icons.car_rental_outlined,
  ),
  MenuItem(
    title: 'App Introduction',
    subTitle: 'Tutorial',
    link: AppRoutes.tutorial,
    icon: Icons.accessible_rounded,
  ),
  MenuItem(
    title: 'Infinite Scroll',
    subTitle: 'Infinite Scroll',
    link: AppRoutes.infiniteScroll,
    icon: Icons.list_alt_rounded,
  ),
];
