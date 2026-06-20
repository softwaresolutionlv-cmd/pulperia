import 'package:delivery_platform/core/models/product.dart';
import 'package:delivery_platform/core/services/demo_catalog_service.dart';

class ProductRepository {
  List<MerchantProduct> products() => DemoCatalogService.products();

  MerchantProduct? productById(String id) => DemoCatalogService.productById(id);

  List<MerchantProduct> featuredProducts() =>
      DemoCatalogService.featuredProducts();

  List<MerchantProduct> searchProducts(String query) {
    return DemoCatalogService.searchProducts(query);
  }

  List<MerchantProduct> productsByMerchant(String merchantId) {
    return DemoCatalogService.productsByMerchant(merchantId);
  }
}
