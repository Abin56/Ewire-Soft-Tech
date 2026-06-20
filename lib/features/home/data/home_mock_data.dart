import 'package:flutter/material.dart';

import 'home_models.dart';

const List<HomeCategory> homeCategories = [
  HomeCategory(label: 'All', icon: Icons.grid_view_rounded),
  HomeCategory(
    label: 'Electronics',
    icon: Icons.headphones_outlined,
    category: 'Electronics',
  ),
  HomeCategory(
    label: 'Fashion',
    icon: Icons.checkroom_outlined,
    category: 'Fashion',
  ),
  HomeCategory(label: 'Beauty', icon: Icons.spa_outlined, category: 'Beauty'),
  HomeCategory(label: 'Home', icon: Icons.home_outlined, category: 'Home'),
];

const List<HomePromo> homePromos = [
  HomePromo(
    label: 'Top Tech',
    title: 'Better gadgets,\nbetter life.',
    ctaLabel: 'Explore Now',
    imageUrl:
        'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods-max-silver/thumbnail.webp',
  ),
  HomePromo(
    label: 'New Season',
    title: 'Fresh styles,\nbig savings.',
    ctaLabel: 'Shop Now',
    imageUrl:
        'https://cdn.dummyjson.com/product-images/mens-shirts/man-plaid-shirt/thumbnail.webp',
  ),
  HomePromo(
    label: 'The Home Edit',
    title: 'Calm spaces,\ncurated for you.',
    ctaLabel: 'Discover',
    imageUrl:
        'https://cdn.dummyjson.com/product-images/home-decoration/house-showpiece-plant/thumbnail.webp',
  ),
  HomePromo(
    label: 'Beauty Lab',
    title: 'Glow up your\ndaily routine.',
    ctaLabel: 'Explore Now',
    imageUrl:
        'https://cdn.dummyjson.com/product-images/fragrances/chanel-coco-noir-eau-de/thumbnail.webp',
  ),
  HomePromo(
    label: 'Weekend Deals',
    title: 'Up to 40% off\nthis weekend.',
    ctaLabel: 'Grab Deals',
    imageUrl:
        'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods/thumbnail.webp',
  ),
];
