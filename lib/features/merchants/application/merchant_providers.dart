import 'package:delivery_platform/core/models/merchant.dart';
import 'package:delivery_platform/core/models/product.dart';
import 'package:delivery_platform/features/merchants/data/merchant_repository.dart';
import 'package:delivery_platform/features/products/application/product_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final merchantRepositoryProvider = Provider<MerchantRepository>((ref) {
  return MerchantRepository();
});

final merchantSearchQueryProvider =
    NotifierProvider<MerchantSearchController, String>(
  MerchantSearchController.new,
);

final selectedMerchantCategoryProvider =
    NotifierProvider<MerchantCategoryController, String>(
  MerchantCategoryController.new,
);

final merchantCategoriesProvider = Provider<List<String>>((ref) {
  return ref.watch(merchantRepositoryProvider).categories();
});

final allMerchantsProvider = Provider<List<Merchant>>((ref) {
  return ref.watch(merchantRepositoryProvider).merchants();
});

final filteredMerchantsProvider = Provider<List<Merchant>>((ref) {
  final query = ref.watch(merchantSearchQueryProvider);
  final category = ref.watch(selectedMerchantCategoryProvider);
  return ref.watch(merchantRepositoryProvider).searchMerchants(
        query: query,
        category: category,
      );
});

final featuredMerchantsProvider = Provider<List<Merchant>>((ref) {
  return ref.watch(merchantRepositoryProvider).featuredMerchants();
});

final merchantByIdProvider = Provider.family<Merchant?, String>((ref, id) {
  return ref.watch(merchantRepositoryProvider).merchantById(id);
});

final merchantProductsProvider = Provider.family<List<MerchantProduct>, String>(
  (ref, merchantId) {
    return ref.watch(productRepositoryProvider).productsByMerchant(merchantId);
  },
);

class MerchantSearchController extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String value) {
    state = value;
  }
}

class MerchantCategoryController extends Notifier<String> {
  @override
  String build() => 'Todas';

  void setCategory(String value) {
    state = value;
  }
}
