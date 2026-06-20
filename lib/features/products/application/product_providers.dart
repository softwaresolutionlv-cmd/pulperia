import 'package:delivery_platform/core/models/product.dart';
import 'package:delivery_platform/features/products/data/product_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

final featuredProductsProvider = Provider<List<MerchantProduct>>((ref) {
  return ref.watch(productRepositoryProvider).featuredProducts();
});

final productByIdProvider = Provider.family<MerchantProduct?, String>(
  (ref, productId) {
    return ref.watch(productRepositoryProvider).productById(productId);
  },
);

final merchantProductsProvider = Provider.family<List<MerchantProduct>, String>(
  (ref, merchantId) {
    return ref.watch(productRepositoryProvider).productsByMerchant(merchantId);
  },
);
