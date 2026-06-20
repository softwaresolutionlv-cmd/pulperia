import 'package:delivery_platform/core/models/merchant.dart';
import 'package:delivery_platform/core/models/product.dart';
import 'package:delivery_platform/core/services/demo_catalog_service.dart';

class MerchantRepository {
  List<Merchant> merchants() => DemoCatalogService.merchants();

  Merchant? merchantById(String id) => DemoCatalogService.merchantById(id);

  List<Merchant> featuredMerchants() => DemoCatalogService.featuredMerchants();

  List<String> categories() => DemoCatalogService.merchantCategories();

  List<Merchant> searchMerchants({
    required String query,
    String category = 'Todas',
  }) {
    return DemoCatalogService.searchMerchants(query: query, category: category);
  }

  List<MerchantProduct> productsByMerchant(String merchantId) {
    return DemoCatalogService.productsByMerchant(merchantId);
  }
}
