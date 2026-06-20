import 'package:flutter/material.dart';

enum MerchantCategory { restaurant, market, cafe, pharmacy, convenience }

extension MerchantCategoryX on MerchantCategory {
  String get label {
    switch (this) {
      case MerchantCategory.restaurant:
        return 'Restaurantes';
      case MerchantCategory.market:
        return 'Mercados';
      case MerchantCategory.cafe:
        return 'Café';
      case MerchantCategory.pharmacy:
        return 'Farmacias';
      case MerchantCategory.convenience:
        return 'Conveniencia';
    }
  }

  IconData get icon {
    switch (this) {
      case MerchantCategory.restaurant:
        return Icons.lunch_dining_rounded;
      case MerchantCategory.market:
        return Icons.storefront_rounded;
      case MerchantCategory.cafe:
        return Icons.local_cafe_rounded;
      case MerchantCategory.pharmacy:
        return Icons.medical_services_rounded;
      case MerchantCategory.convenience:
        return Icons.shopping_bag_rounded;
    }
  }
}

class Merchant {
  const Merchant({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.rating,
    required this.deliveryFee,
    required this.minimumOrder,
    required this.etaMinutes,
    required this.isOpen,
    required this.isFeatured,
    this.isMarket = false,
    this.promotionTags = const <String>[],
    required this.distanceKm,
    required this.city,
    required this.coverColorValue,
    required this.accentColorValue,
  });

  final String id;
  final String name;
  final MerchantCategory category;
  final String description;
  final double rating;
  final double deliveryFee;
  final double minimumOrder;
  final int etaMinutes;
  final bool isOpen;
  final bool isFeatured;
  final bool isMarket;
  final List<String> promotionTags;
  final double distanceKm;
  final String city;
  final int coverColorValue;
  final int accentColorValue;

  Color get coverColor => Color(coverColorValue);

  Color get accentColor => Color(accentColorValue);
}
