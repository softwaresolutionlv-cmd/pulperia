import 'package:delivery_platform/core/models/merchant.dart';
import 'package:delivery_platform/core/models/product.dart';

class DemoCatalogService {
  DemoCatalogService._();

  static const List<Merchant> _merchants = <Merchant>[
    Merchant(
      id: 'merchant-las-flores',
      name: 'Las Flores Cafe',
      category: MerchantCategory.cafe,
      description: 'Bebidas frias, postres artesanales y desayunos rapidos.',
      rating: 4.9,
      deliveryFee: 0,
      minimumOrder: 8,
      etaMinutes: 18,
      isOpen: true,
      isFeatured: true,
      distanceKm: 0.8,
      city: 'Centro',
      coverColorValue: 0xFFE90058,
      accentColorValue: 0xFFFFC9DB,
    ),
    Merchant(
      id: 'merchant-don-paco',
      name: 'Don Paco Grill',
      category: MerchantCategory.restaurant,
      description: 'Comida casera, asados y combos familiares.',
      rating: 4.7,
      deliveryFee: 1.5,
      minimumOrder: 12,
      etaMinutes: 24,
      isOpen: true,
      isFeatured: true,
      distanceKm: 1.4,
      city: 'Barrio Sur',
      coverColorValue: 0xFF5F16C5,
      accentColorValue: 0xFFD8C9FF,
    ),
    Merchant(
      id: 'merchant-pulperia-centro',
      name: 'Pulperia Centro',
      category: MerchantCategory.market,
      description: 'Abarrotes, frutas, limpieza y productos de la canasta.',
      rating: 4.8,
      deliveryFee: 0.99,
      minimumOrder: 10,
      etaMinutes: 16,
      isOpen: true,
      isFeatured: true,
      isMarket: true,
      promotionTags: <String>['Delivery gratis', 'Combo semanal'],
      distanceKm: 0.5,
      city: 'Zona 1',
      coverColorValue: 0xFFFF7A00,
      accentColorValue: 0xFFFFD7A8,
    ),
    Merchant(
      id: 'merchant-vida',
      name: 'Farmacia Vida',
      category: MerchantCategory.pharmacy,
      description: 'Medicinas, higiene personal y atencion rapida.',
      rating: 4.6,
      deliveryFee: 1.2,
      minimumOrder: 6,
      etaMinutes: 14,
      isOpen: true,
      isFeatured: false,
      isMarket: true,
      promotionTags: <String>['2x1 en productos seleccionados'],
      distanceKm: 1.1,
      city: 'Avenida Principal',
      coverColorValue: 0xFF17A589,
      accentColorValue: 0xFFC6F3EA,
    ),
    Merchant(
      id: 'merchant-aurora',
      name: 'Aurora Snacks',
      category: MerchantCategory.convenience,
      description: 'Snacks, bebidas y antojos para resolver en minutos.',
      rating: 4.5,
      deliveryFee: 1,
      minimumOrder: 7,
      etaMinutes: 20,
      isOpen: false,
      isFeatured: false,
      isMarket: true,
      promotionTags: <String>['Promocion nocturna'],
      distanceKm: 2.0,
      city: 'Colonia Norte',
      coverColorValue: 0xFF0B1D51,
      accentColorValue: 0xFFCAD8FF,
    ),
    Merchant(
      id: 'merchant-bonanza',
      name: 'Bonanza Market',
      category: MerchantCategory.market,
      description: 'Despensa completa, bebidas y ofertas de fin de semana.',
      rating: 4.8,
      deliveryFee: 0.75,
      minimumOrder: 9,
      etaMinutes: 19,
      isOpen: true,
      isFeatured: false,
      isMarket: true,
      promotionTags: <String>['15% en despensa'],
      distanceKm: 1.7,
      city: 'Plaza Sur',
      coverColorValue: 0xFF1E8C5A,
      accentColorValue: 0xFFCFF7E4,
    ),
  ];

  static const List<MerchantProduct> _products = <MerchantProduct>[
    MerchantProduct(
      id: 'product-lf-1',
      merchantId: 'merchant-las-flores',
      name: 'Cafe Latte',
      description: 'Cafe suave con leche vaporizada y espuma cremosa.',
      price: 3.5,
      category: 'Bebidas',
      isAvailable: true,
      isFeatured: true,
      unit: 'Unidad',
    ),
    MerchantProduct(
      id: 'product-lf-2',
      merchantId: 'merchant-las-flores',
      name: 'Cheesecake de frutos rojos',
      description: 'Postre frio con base crujiente y salsa natural.',
      price: 4.25,
      category: 'Postres',
      isAvailable: true,
      isFeatured: true,
      unit: 'Porcion',
    ),
    MerchantProduct(
      id: 'product-lf-3',
      merchantId: 'merchant-las-flores',
      name: 'Croissant mixto',
      description: 'Pan horneado con jamon, queso y mantequilla.',
      price: 2.9,
      category: 'Desayunos',
      isAvailable: true,
      isFeatured: false,
      unit: 'Unidad',
    ),
    MerchantProduct(
      id: 'product-dp-1',
      merchantId: 'merchant-don-paco',
      name: 'Combo familiar',
      description: 'Pollo, arroz, ensalada y bebida de 2 litros.',
      price: 17.9,
      category: 'Combos',
      isAvailable: true,
      isFeatured: true,
      unit: 'Combo',
    ),
    MerchantProduct(
      id: 'product-dp-2',
      merchantId: 'merchant-don-paco',
      name: 'Hamburguesa doble',
      description: 'Carne, queso, vegetales frescos y papas.',
      price: 6.95,
      category: 'Hamburguesas',
      isAvailable: true,
      isFeatured: true,
      unit: 'Unidad',
    ),
    MerchantProduct(
      id: 'product-dp-3',
      merchantId: 'merchant-don-paco',
      name: 'Tacos de res',
      description: 'Tres piezas con salsa y guarnicion.',
      price: 5.5,
      category: 'Platos',
      isAvailable: true,
      isFeatured: false,
      unit: 'Orden',
    ),
    MerchantProduct(
      id: 'product-pc-1',
      merchantId: 'merchant-pulperia-centro',
      name: 'Arroz 5 lb',
      description: 'Presentacion domestica para despensa diaria.',
      price: 4.1,
      category: 'Abarrotes',
      isAvailable: true,
      isFeatured: true,
      unit: 'Bolsa',
    ),
    MerchantProduct(
      id: 'product-pc-2',
      merchantId: 'merchant-pulperia-centro',
      name: 'Paquete de huevos',
      description: 'Docena fresca con entrega rapida.',
      price: 2.85,
      category: 'Lacteos',
      isAvailable: true,
      isFeatured: true,
      unit: 'Docena',
    ),
    MerchantProduct(
      id: 'product-pc-3',
      merchantId: 'merchant-pulperia-centro',
      name: 'Aceite vegetal',
      description: 'Botella de 1 litro para cocina diaria.',
      price: 3.75,
      category: 'Abarrotes',
      isAvailable: true,
      isFeatured: false,
      unit: 'Botella',
    ),
    MerchantProduct(
      id: 'product-v-1',
      merchantId: 'merchant-vida',
      name: 'Vitamina C',
      description: 'Caja de 30 tabletas efervescentes.',
      price: 5.4,
      category: 'Salud',
      isAvailable: true,
      isFeatured: true,
      unit: 'Caja',
    ),
    MerchantProduct(
      id: 'product-v-2',
      merchantId: 'merchant-vida',
      name: 'Gel antibacterial',
      description: 'Presentacion de bolsillo para uso diario.',
      price: 1.95,
      category: 'Higiene',
      isAvailable: true,
      isFeatured: false,
      unit: 'Unidad',
    ),
    MerchantProduct(
      id: 'product-v-3',
      merchantId: 'merchant-vida',
      name: 'Curitas surtidas',
      description: 'Kit basico para primeros auxilios.',
      price: 2.2,
      category: 'Salud',
      isAvailable: true,
      isFeatured: true,
      unit: 'Paquete',
    ),
    MerchantProduct(
      id: 'product-bm-1',
      merchantId: 'merchant-bonanza',
      name: 'Soda cola 2L',
      description: 'Refresco frio para compartir.',
      price: 2.6,
      category: 'Bebidas',
      isAvailable: true,
      isFeatured: true,
      unit: 'Botella',
    ),
    MerchantProduct(
      id: 'product-bm-2',
      merchantId: 'merchant-bonanza',
      name: 'Papas fritas familiares',
      description: 'Bolsa grande para picar en casa.',
      price: 1.8,
      category: 'Snacks',
      isAvailable: true,
      isFeatured: true,
      unit: 'Bolsa',
    ),
    MerchantProduct(
      id: 'product-bm-3',
      merchantId: 'merchant-bonanza',
      name: 'Galletas surtidas',
      description: 'Caja variada para merienda.',
      price: 3.2,
      category: 'Snacks',
      isAvailable: false,
      isFeatured: false,
      unit: 'Caja',
    ),
  ];

  static List<Merchant> merchants() => List<Merchant>.unmodifiable(_merchants);

  static Merchant? merchantById(String id) {
    for (final merchant in _merchants) {
      if (merchant.id == id) {
        return merchant;
      }
    }
    return null;
  }

  static List<Merchant> featuredMerchants() {
    return _merchants.where((merchant) => merchant.isFeatured).toList();
  }

  static List<String> merchantCategories() {
    return <String>[
      'Todas',
      ...MerchantCategory.values.map((category) => category.label),
    ];
  }

  static List<Merchant> searchMerchants({
    required String query,
    String category = 'Todas',
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return _merchants.where((merchant) {
      final matchesCategory = category == 'Todas' ||
          merchant.category.label == category;
      final matchesQuery = normalizedQuery.isEmpty ||
          merchant.name.toLowerCase().contains(normalizedQuery) ||
          merchant.description.toLowerCase().contains(normalizedQuery) ||
          merchant.city.toLowerCase().contains(normalizedQuery) ||
          merchant.category.label.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  static List<MerchantProduct> products() =>
      List<MerchantProduct>.unmodifiable(_products);

  static MerchantProduct? productById(String id) {
    for (final product in _products) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }

  static List<MerchantProduct> productsByMerchant(String merchantId) {
    return _products
        .where((product) => product.merchantId == merchantId)
        .toList();
  }

  static List<MerchantProduct> featuredProducts() {
    return _products.where((product) => product.isFeatured).toList();
  }

  static List<MerchantProduct> searchProducts(String query) {
    final normalizedQuery = query.trim().toLowerCase();
    return _products.where((product) {
      if (normalizedQuery.isEmpty) {
        return true;
      }
      return product.name.toLowerCase().contains(normalizedQuery) ||
          product.description.toLowerCase().contains(normalizedQuery) ||
          product.category.toLowerCase().contains(normalizedQuery);
    }).toList();
  }
}
