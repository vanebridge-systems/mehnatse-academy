import 'package:flutter/material.dart';



class MenuItemModel {
  final String title;
  final IconData icon;
  final List<String> children;

  const MenuItemModel({
    required this.title,
    required this.icon,
    this.children = const [],
  });

  bool get hasChildren => children.isNotEmpty;
}
class MenuData {
  static final List<MenuItemModel> items = [
    MenuItemModel(
      title: 'Home',
      icon: Icons.home_outlined,
    ),

    MenuItemModel(
      title: 'About Us',
      icon: Icons.info_outline,
    ),

    MenuItemModel(
      title: 'Courses',
      icon: Icons.menu_book_outlined,
      children: const [
        'CBSE',
        'ICSE',
        'ISC',
      ],
    ),

    MenuItemModel(
      title: 'Services',
      icon: Icons.miscellaneous_services_outlined,
      children: const [
        'Online Classes',
        'Offline Classes',
        'Study Material',
      ],
    ),


    MenuItemModel(
      title: 'Blog',
      icon: Icons.article_outlined,
    ),
  ];
}