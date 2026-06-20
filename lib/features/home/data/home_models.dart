import 'package:flutter/material.dart';

@immutable
class HomeCategory {
  const HomeCategory({
    required this.label,
    required this.icon,
    this.category = '',
  });

  final String label;
  final IconData icon;
  final String category;

  bool get isAll => category.isEmpty;
}

@immutable
class HomePromo {
  const HomePromo({
    required this.label,
    required this.title,
    required this.ctaLabel,
    required this.imageUrl,
  });

  final String label;
  final String title;
  final String ctaLabel;
  final String imageUrl;
}
