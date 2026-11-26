import 'package:flutter/material.dart';

/// A category's `#RRGGBB` color, or the accent if it cannot be read.
Color categoryColor(BuildContext context, String hex) {
  final value = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
  return value == null
      ? Theme.of(context).colorScheme.primary
      : Color(0xFF000000 | value);
}

/// The Material icon names the category catalog uses.
IconData categoryIcon(String name) => switch (name) {
  'payments' => Icons.payments_outlined,
  'work' => Icons.work_outline,
  'storefront' => Icons.storefront_outlined,
  'family_restroom' => Icons.family_restroom,
  'trending_up' => Icons.trending_up,
  'add_card' => Icons.add_card,
  'home' => Icons.home_outlined,
  'bolt' => Icons.bolt,
  'shopping_cart' => Icons.shopping_cart_outlined,
  'directions_bus' => Icons.directions_bus_outlined,
  'medical_services' => Icons.medical_services_outlined,
  'school' => Icons.school_outlined,
  'credit_card' => Icons.credit_card,
  'shield' => Icons.shield_outlined,
  'restaurant' => Icons.restaurant,
  'delivery_dining' => Icons.delivery_dining_outlined,
  'movie' => Icons.movie_outlined,
  'subscriptions' => Icons.subscriptions_outlined,
  'shopping_bag' => Icons.shopping_bag_outlined,
  'flight' => Icons.flight,
  'spa' => Icons.spa_outlined,
  'redeem' => Icons.redeem,
  'more_horiz' => Icons.more_horiz,
  _ => Icons.label_outline,
};
