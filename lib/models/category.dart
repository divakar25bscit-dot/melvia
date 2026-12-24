import 'package:flutter/material.dart';

class Category {
  final String name;
  final String description;
  final String imageUrl;
  final IconData icon;

  const Category({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.icon,
  });
}
