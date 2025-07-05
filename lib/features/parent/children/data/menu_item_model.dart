import 'package:flutter/material.dart';

class MenuItemModel {
  final Widget icon;
  final String title;
  final VoidCallback onTap;

  MenuItemModel({required this.icon, required this.title, required this.onTap});
}
