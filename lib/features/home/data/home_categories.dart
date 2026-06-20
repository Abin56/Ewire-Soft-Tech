import 'package:flutter/material.dart';

import '../../products/data/models/product.dart';
import 'home_models.dart';

const _allCategory = HomeCategory(label: 'All', icon: Icons.grid_view_rounded);

List<HomeCategory> buildHomeCategories(List<Product> products) {
  final slugs =
      <String>{
        for (final p in products)
          if (p.category.trim().isNotEmpty) p.category,
      }.toList()..sort();

  return [
    _allCategory,
    for (final slug in slugs)
      HomeCategory(
        label: prettyCategoryLabel(slug),
        icon: categoryIcon(slug),
        category: slug,
      ),
  ];
}

String prettyCategoryLabel(String slug) => slug
    .split(RegExp(r'[-_\s]+'))
    .where((word) => word.isNotEmpty)
    .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
    .join(' ');

IconData categoryIcon(String slug) {
  final c = slug.toLowerCase();
  if (c.contains('beaut') || c.contains('skin') || c.contains('care')) {
    return Icons.spa_outlined;
  }
  if (c.contains('fragrance') || c.contains('perfume')) {
    return Icons.local_florist_outlined;
  }
  if (c.contains('grocer')) return Icons.local_grocery_store_outlined;
  if (c.contains('furniture')) return Icons.chair_outlined;
  if (c.contains('kitchen')) return Icons.kitchen_outlined;
  if (c.contains('home') || c.contains('decor')) return Icons.home_outlined;
  if (c.contains('laptop')) return Icons.laptop_mac_outlined;
  if (c.contains('phone') || c.contains('mobile') || c.contains('tablet')) {
    return Icons.smartphone_outlined;
  }
  if (c.contains('watch')) return Icons.watch_outlined;
  if (c.contains('shoe')) return Icons.directions_walk_rounded;
  if (c.contains('bag')) return Icons.shopping_bag_outlined;
  if (c.contains('jewel')) return Icons.diamond_outlined;
  if (c.contains('sunglass') || c.contains('glass')) {
    return Icons.wb_sunny_outlined;
  }
  if (c.contains('shirt') ||
      c.contains('top') ||
      c.contains('dress') ||
      c.contains('cloth') ||
      c.contains('fashion')) {
    return Icons.checkroom_outlined;
  }
  if (c.contains('sport')) return Icons.sports_basketball_outlined;
  if (c.contains('vehicle') || c.contains('motorcycle') || c.contains('car')) {
    return Icons.directions_car_outlined;
  }
  if (c.contains('electronic')) return Icons.devices_other_outlined;
  return Icons.category_outlined;
}
