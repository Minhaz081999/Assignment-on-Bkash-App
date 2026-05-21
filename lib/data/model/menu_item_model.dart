import 'package:flutter/material.dart';

class MenuItemModel {
  final IconData icon;
  final String title;
  final String? badgeText; // যেমন: Discover bKash এর পাশে 'New!' লেখা আছে, সেটার জন্য

  MenuItemModel({
    required this.icon,
    required this.title,
    this.badgeText,
  });

  // এটি হলো আমাদের ডামি ডাটার লিস্ট (Sample Data)
  static List<MenuItemModel> menuList = [
    MenuItemModel(icon: Icons.home_outlined, title: 'Home'),
    MenuItemModel(icon: Icons.insert_chart_outlined, title: 'Statements'),
    MenuItemModel(icon: Icons.warning_amber_rounded, title: 'Limit'),
    MenuItemModel(icon: Icons.headset_mic_outlined, title: 'Customer Service'),
    MenuItemModel(icon: Icons.location_on_outlined, title: 'bKash Map'),
    MenuItemModel(icon: Icons.info_outline, title: 'Information Update'),
    MenuItemModel(icon: Icons.assignment_ind_outlined, title: 'Nominee Update'),
    MenuItemModel(icon: Icons.explore_outlined, title: 'Discover bKash', badgeText: 'New!'),
    MenuItemModel(icon: Icons.person_add_alt_outlined, title: 'Refer bKash App'),
    MenuItemModel(icon: Icons.logout_rounded, title: 'Log out'),
  ];
}