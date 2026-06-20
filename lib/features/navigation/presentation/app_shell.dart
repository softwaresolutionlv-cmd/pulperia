import 'package:delivery_platform/core/models/app_user.dart';
import 'package:delivery_platform/core/models/merchant.dart';
import 'package:delivery_platform/core/models/order.dart';
import 'package:delivery_platform/core/models/product.dart';
import 'package:delivery_platform/core/services/demo_order_service.dart';
import 'package:delivery_platform/core/utils/formatters.dart';
import 'package:delivery_platform/features/auth/application/auth_providers.dart';
import 'package:delivery_platform/features/merchants/application/merchant_providers.dart';
import 'package:delivery_platform/features/merchants/presentation/merchant_detail_screen.dart';
import 'package:delivery_platform/features/products/application/product_providers.dart';
import 'package:delivery_platform/features/products/presentation/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppSection { home, markets, promotions, orders, profile, settings }

final appSectionProvider =
    NotifierProvider<AppSectionController, AppSection>(AppSectionController.new);

class AppSectionController extends Notifier<AppSection> {
  @override
  AppSection build() => AppSection.home;

  void open(AppSection section) {
    state = section;
  }
}

class AppShell extends ConsumerWidget {
  const AppShell({
    super.key,
    required this.profile,
    required this.sessionEmail,
  });

  final AppUser? profile;
  final String sessionEmail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final section = ref.watch(appSectionProvider);
    final title = _sectionTitle(section);
    final body = switch (section) {
      AppSection.home => _HomeModulePage(profile: profile, sessionEmail: sessionEmail),
      AppSection.markets => const _MarketsModulePage(),
      AppSection.promotions => const _PromotionsModulePage(),
      AppSection.orders => const _OrdersModulePage(),
      AppSection.profile => _ProfileModulePage(profile: profile, sessionEmail: sessionEmail),
      AppSection.settings => const _SettingsModulePage(),
    };

    return Scaffold(
      drawer: _AppDrawer(
        profile: profile,
        sessionEmail: sessionEmail,
      ),
      appBar: AppBar(
        title: Text(title),
        actions: [
          TextButton(
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
            child: const Text('Salir'),
          ),
        ],
      ),
      body: body,
    );
  }
}

class _AppDrawer extends ConsumerWidget {
  const _AppDrawer({
    required this.profile,
    required this.sessionEmail,
  });

  final AppUser? profile;
  final String sessionEmail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(appSectionProvider);
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE90058), Color(0xFFF0146A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Pulperia',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    profile?.fullName.isNotEmpty == true
                        ? profile!.fullName
                        : sessionEmail,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            _DrawerTile(
              icon: Icons.home_rounded,
              label: 'Inicio',
              selected: current == AppSection.home,
              onTap: () => _select(context, ref, AppSection.home),
            ),
            _DrawerTile(
              icon: Icons.storefront_rounded,
              label: 'Mercados',
              selected: current == AppSection.markets,
              onTap: () => _select(context, ref, AppSection.markets),
            ),
            _DrawerTile(
              icon: Icons.local_offer_rounded,
              label: 'Promociones',
              selected: current == AppSection.promotions,
              onTap: () => _select(context, ref, AppSection.promotions),
            ),
            _DrawerTile(
              icon: Icons.receipt_long_rounded,
              label: 'Pedidos',
              selected: current == AppSection.orders,
              onTap: () => _select(context, ref, AppSection.orders),
            ),
            _DrawerTile(
              icon: Icons.person_rounded,
              label: 'Mi Perfil',
              selected: current == AppSection.profile,
              onTap: () => _select(context, ref, AppSection.profile),
            ),
            _DrawerTile(
              icon: Icons.settings_rounded,
              label: 'Configuracion',
              selected: current == AppSection.settings,
              onTap: () => _select(context, ref, AppSection.settings),
            ),
          ],
        ),
      ),
    );
  }

  void _select(BuildContext context, WidgetRef ref, AppSection section) {
    ref.read(appSectionProvider.notifier).open(section);
    Navigator.of(context).pop();
  }
}

class _DrawerTile extends StatelessWidget {
  const _DrawerTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: selected,
      onTap: onTap,
    );
  }
}

class _HomeModulePage extends ConsumerWidget {
  const _HomeModulePage({
    required this.profile,
    required this.sessionEmail,
  });

  final AppUser? profile;
  final String sessionEmail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentProfile = profile;
    final role = currentProfile?.role.label ?? 'Cliente';
    final merchants = ref.watch(filteredMerchantsProvider);
    final categories = ref.watch(merchantCategoriesProvider);
    final featuredProducts = ref.watch(featuredProductsProvider);
    final selectedCategory = ref.watch(selectedMerchantCategoryProvider);
    final topMerchants = ref
        .watch(featuredMerchantsProvider)
        .where((merchant) => merchant.isFeatured)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        _DeliveryLocationHeader(
          title: currentProfile?.fullName.isNotEmpty == true
              ? 'Hola, ${currentProfile!.fullName.split(' ').first}'
              : 'Hola',
          subtitle: 'Gestiona tus pedidos desde un solo lugar.',
          sessionEmail: currentProfile?.email ?? sessionEmail,
        ),
        const SizedBox(height: 16),
        _SessionCard(
          title: currentProfile?.fullName.isNotEmpty == true
              ? currentProfile!.fullName
              : 'Sin nombre',
          email: currentProfile?.email ?? sessionEmail,
          role: role,
          phone: currentProfile?.phone ?? 'No registrado',
          active: currentProfile?.isActive ?? true,
        ),
        const SizedBox(height: 18),
        _SearchBar(
          onChanged: (value) =>
              ref.read(merchantSearchQueryProvider.notifier).setQuery(value),
        ),
        const SizedBox(height: 18),
        const _HeroBanner(),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Categorias', style: Theme.of(context).textTheme.titleLarge),
            TextButton(
              onPressed: () {
                ref
                    .read(selectedMerchantCategoryProvider.notifier)
                    .setCategory('Todas');
              },
              child: const Text('Limpiar'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: categories
                .map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: _CategoryChip(
                      label: category,
                      selected: selectedCategory == category,
                      onTap: () {
                        ref
                            .read(selectedMerchantCategoryProvider.notifier)
                            .setCategory(category);
                      },
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Destacados',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            TextButton(
              onPressed: () {
                ref.read(appSectionProvider.notifier).open(AppSection.promotions);
              },
              child: const Text('Promociones'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: topMerchants.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final merchant = topMerchants[index];
              return _MerchantCard(
                merchant: merchant,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => MerchantDetailScreen(
                        merchantId: merchant.id,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Comercios cercanos',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            TextButton(
              onPressed: () {
                ref.read(appSectionProvider.notifier).open(AppSection.markets);
              },
              child: const Text('Mercados'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (merchants.isEmpty)
          const _EmptyResultsCard()
        else
          ...merchants.take(4).map(
                (merchant) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _MerchantCard(
                    merchant: merchant,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              MerchantDetailScreen(merchantId: merchant.id),
                        ),
                      );
                    },
                  ),
                ),
              ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Productos populares',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            TextButton(
              onPressed: () {
                ref.read(appSectionProvider.notifier).open(AppSection.orders);
              },
              child: const Text('Pedidos'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: featuredProducts.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = featuredProducts[index];
              final merchant = ref.watch(
                merchantByIdProvider(product.merchantId),
              );
              if (merchant == null) {
                return const SizedBox.shrink();
              }
              return _ProductCard(
                merchant: merchant,
                product: product,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ProductDetailScreen(
                        merchant: merchant,
                        product: product,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _QuickActionCard(
                title: 'Promociones',
                subtitle: 'Ver descuentos activos',
                icon: Icons.local_offer_rounded,
                onTap: () {
                  ref
                      .read(appSectionProvider.notifier)
                      .open(AppSection.promotions);
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionCard(
                title: 'Mercados',
                subtitle: 'Explorar abarrotes',
                icon: Icons.storefront_rounded,
                onTap: () {
                  ref.read(appSectionProvider.notifier).open(AppSection.markets);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MarketsModulePage extends ConsumerWidget {
  const _MarketsModulePage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final markets =
        ref.watch(allMerchantsProvider).where((merchant) => merchant.isMarket).toList();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _ModuleHeader(
          title: 'Mercados',
          subtitle:
              'Supermercados, tiendas de conveniencia, minisuper y abarrotes.',
        ),
        const SizedBox(height: 16),
        ...markets.map(
          (merchant) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _MarketTile(
              merchant: merchant,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => MerchantDetailScreen(merchantId: merchant.id),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _PromotionsModulePage extends ConsumerWidget {
  const _PromotionsModulePage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final merchants = ref
        .watch(allMerchantsProvider)
        .where((merchant) => merchant.promotionTags.isNotEmpty)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _ModuleHeader(
          title: 'Promociones',
          subtitle:
              'Descuentos, delivery gratis, combos y ofertas especiales activas.',
        ),
        const SizedBox(height: 16),
        ...merchants.map(
          (merchant) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _PromotionTile(
              merchant: merchant,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => MerchantDetailScreen(merchantId: merchant.id),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _OrdersModulePage extends StatelessWidget {
  const _OrdersModulePage();

  @override
  Widget build(BuildContext context) {
    final orders = DemoOrderService.orders();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const _ModuleHeader(
          title: 'Pedidos',
          subtitle: 'Historial completo con detalle de productos y reorden.',
        ),
        const SizedBox(height: 16),
        ...orders.map(
          (order) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _OrderTile(order: order),
          ),
        ),
      ],
    );
  }
}

class _ProfileModulePage extends ConsumerWidget {
  const _ProfileModulePage({
    required this.profile,
    required this.sessionEmail,
  });

  final AppUser? profile;
  final String sessionEmail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentProfile = profile;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const _ModuleHeader(
          title: 'Mi Perfil',
          subtitle:
              'Centraliza tu cuenta, direcciones, cupones, ayuda y accesos rapidos.',
        ),
        const SizedBox(height: 16),
        _ProfileHeaderCard(
          profile: currentProfile,
          sessionEmail: sessionEmail,
          onEdit: () => _showEditProfileSheet(context, ref, currentProfile),
        ),
        const SizedBox(height: 16),
        _ProfileSectionCard(
          title: 'Informacion personal',
          children: [
            _InfoLine(label: 'Nombre completo', value: currentProfile?.fullName ?? 'Sin nombre'),
            _InfoLine(label: 'Correo electronico', value: currentProfile?.email ?? sessionEmail),
            _InfoLine(label: 'Telefono', value: currentProfile?.phone ?? 'No registrado'),
          ],
        ),
        const SizedBox(height: 12),
        _ActionGrid(
          items: [
            _ActionItem(
              icon: Icons.confirmation_number_rounded,
              title: 'Cupones',
              subtitle: 'Revisar descuentos disponibles',
            ),
            _ActionItem(
              icon: Icons.help_center_rounded,
              title: 'Ayuda',
              subtitle: 'Soporte y preguntas frecuentes',
            ),
            _ActionItem(
              icon: Icons.location_on_rounded,
              title: 'Direcciones',
              subtitle: 'Guardar ubicaciones frecuentes',
            ),
            _ActionItem(
              icon: Icons.favorite_rounded,
              title: 'Favoritos',
              subtitle: 'Comercios guardados',
            ),
            _ActionItem(
              icon: Icons.credit_card_rounded,
              title: 'Pagos',
              subtitle: 'Metodos de pago',
            ),
            _ActionItem(
              icon: Icons.notifications_active_rounded,
              title: 'Notificaciones',
              subtitle: 'Preferencias de aviso',
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ProfileSectionCard(
          title: 'Opciones de cuenta',
          children: [
            _ProfileAction(
              icon: Icons.storefront_rounded,
              label: 'Registrar mi negocio',
              onTap: () {},
            ),
            _ProfileAction(
              icon: Icons.settings_rounded,
              label: 'Configuracion de cuenta',
              onTap: () {
                ref.read(appSectionProvider.notifier).open(AppSection.settings);
              },
            ),
            _ProfileAction(
              icon: Icons.logout_rounded,
              label: 'Cerrar sesion',
              onTap: () => ref.read(authControllerProvider.notifier).signOut(),
            ),
            _ProfileAction(
              icon: Icons.delete_forever_rounded,
              label: 'Eliminar cuenta',
              onTap: () {},
              destructive: true,
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _showEditProfileSheet(
    BuildContext context,
    WidgetRef ref,
    AppUser? profile,
  ) async {
    final nameController =
        TextEditingController(text: profile?.fullName ?? '');
    final phoneController =
        TextEditingController(text: profile?.phone ?? '');

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              decoration: const BoxDecoration(
                color: Color(0xFFF7F7FB),
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Editar perfil', style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Nombre completo'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(labelText: 'Telefono'),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        await ref.read(authControllerProvider.notifier).updateProfile(
                              fullName: nameController.text,
                              phone: phoneController.text,
                            );
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      child: const Text('Guardar cambios'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
    nameController.dispose();
    phoneController.dispose();
  }
}

class _SettingsModulePage extends StatelessWidget {
  const _SettingsModulePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        _ModuleHeader(
          title: 'Configuracion',
          subtitle:
              'Ajustes generales de notificaciones, idioma, privacidad y tema.',
        ),
        SizedBox(height: 16),
        _SettingsCard(
          title: 'Preferencias',
          items: [
            'Notificaciones',
            'Idioma',
            'Tema oscuro / claro',
          ],
        ),
        SizedBox(height: 12),
        _SettingsCard(
          title: 'Legal',
          items: [
            'Privacidad',
            'Terminos y condiciones',
            'Politica de privacidad',
          ],
        ),
      ],
    );
  }
}

String _sectionTitle(AppSection section) {
  return switch (section) {
    AppSection.home => 'Inicio',
    AppSection.markets => 'Mercados',
    AppSection.promotions => 'Promociones',
    AppSection.orders => 'Pedidos',
    AppSection.profile => 'Mi Perfil',
    AppSection.settings => 'Configuracion',
  };
}

class _ModuleHeader extends StatelessWidget {
  const _ModuleHeader({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE90058), Color(0xFFF0146A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white70, height: 1.35),
          ),
        ],
      ),
    );
  }
}

class _DeliveryLocationHeader extends StatelessWidget {
  const _DeliveryLocationHeader({
    required this.title,
    required this.subtitle,
    required this.sessionEmail,
  });

  final String title;
  final String subtitle;
  final String sessionEmail;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE90058), Color(0xFFF0146A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 30,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.place_rounded, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Text(
                  sessionEmail,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({
    required this.title,
    required this.email,
    required this.role,
    required this.phone,
    required this.active,
  });

  final String title;
  final String email;
  final String role;
  final String phone;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sesion activa',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('Correo: $email'),
          const SizedBox(height: 6),
          Text('Telefono: $phone'),
          const SizedBox(height: 6),
          Text('Rol: $role'),
          const SizedBox(height: 6),
          Text('Estado: ${active ? 'Activo' : 'Inactivo'}'),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
      ),
      child: TextField(
        onChanged: onChanged,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Locales, platos y productos',
          prefixIcon: Icon(Icons.search_rounded),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0B1D51), Color(0xFF173B8C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Navegacion nueva',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Menu lateral centralizado',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    height: 1.05,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Accede a Inicio, Mercados, Promociones, Pedidos, Mi Perfil y Configuracion desde cualquier seccion.',
                  style: TextStyle(color: Colors.white70, height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const Icon(
            Icons.menu_rounded,
            color: Colors.white,
            size: 78,
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: const Color(0xFFE90058),
      labelStyle: TextStyle(
        color: selected ? Colors.white : const Color(0xFF18213A),
        fontWeight: FontWeight.w700,
      ),
      backgroundColor: Colors.white,
      side: BorderSide(color: Colors.black.withValues(alpha: 0.05)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
    );
  }
}

class _MerchantCard extends StatelessWidget {
  const _MerchantCard({
    required this.merchant,
    required this.onTap,
  });

  final Merchant merchant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      merchant.coverColor,
                      merchant.coverColor.withValues(alpha: 0.65),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 14,
                      top: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          merchant.category.label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 16,
                      child: Icon(
                        merchant.category.icon,
                        color: Colors.white,
                        size: 42,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(
                merchant.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text(
                merchant.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _StatPill(
                    icon: Icons.star_rounded,
                    label: merchant.rating.toStringAsFixed(1),
                  ),
                  const SizedBox(width: 8),
                  _StatPill(
                    icon: Icons.timer_rounded,
                    label: '${merchant.etaMinutes} min',
                  ),
                  const SizedBox(width: 8),
                  _StatPill(
                    icon: Icons.local_shipping_rounded,
                    label: merchant.deliveryFee == 0
                        ? 'Gratis'
                        : formatMoney(merchant.deliveryFee),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7FB),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFFE90058)),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.merchant,
    required this.product,
    required this.onTap,
  });

  final Merchant merchant;
  final MerchantProduct product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 76,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        merchant.accentColor,
                        merchant.accentColor.withValues(alpha: 0.3),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.fastfood_rounded,
                      size: 34,
                      color: Color(0xFFE90058),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  merchant.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formatMoney(product.price),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (product.isAvailable)
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Colors.green,
                        size: 18,
                      )
                    else
                      const Icon(
                        Icons.cancel_rounded,
                        color: Colors.red,
                        size: 18,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyResultsCard extends StatelessWidget {
  const _EmptyResultsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
      ),
      child: Text(
        'No encontramos comercios con ese filtro. Prueba con otra categoria o palabra clave.',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: const Color(0xFFE90058)),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _MarketTile extends StatelessWidget {
  const _MarketTile({
    required this.merchant,
    required this.onTap,
  });

  final Merchant merchant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [merchant.coverColor, merchant.coverColor.withValues(alpha: 0.6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(merchant.category.icon, color: Colors.white, size: 34),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(merchant.name, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      merchant.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _MiniTag(label: merchant.category.label),
                        _MiniTag(label: merchant.isOpen ? 'Abierto' : 'Cerrado'),
                        _MiniTag(label: '${merchant.etaMinutes} min'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PromotionTile extends StatelessWidget {
  const _PromotionTile({
    required this.merchant,
    required this.onTap,
  });

  final Merchant merchant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(merchant.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: merchant.promotionTags
                    .map((promotion) => _MiniTag(label: promotion))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.order});

  final OrderSummary order;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(order.orderNumber, style: Theme.of(context).textTheme.titleMedium),
                Text(order.status.label, style: Theme.of(context).textTheme.labelLarge),
              ],
            ),
            const SizedBox(height: 8),
            Text(order.merchantName),
            const SizedBox(height: 4),
            Text(_formatDate(order.createdAt)),
            const SizedBox(height: 10),
            ...order.items.map(
              (item) => Text('${item.quantity} x ${item.productName}'),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(formatMoney(order.total), style: Theme.of(context).textTheme.titleMedium),
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reordenando pedido demo...')),
                    );
                  },
                  child: const Text('Volver a ordenar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime value) {
    return '${value.day.toString().padLeft(2, '0')}/${value.month.toString().padLeft(2, '0')}/${value.year} ${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({
    required this.profile,
    required this.sessionEmail,
    required this.onEdit,
  });

  final AppUser? profile;
  final String sessionEmail;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(28),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: const Color(0xFFE90058).withValues(alpha: 0.12),
              child: Text(
                (profile?.fullName.isNotEmpty == true)
                    ? profile!.fullName[0].toUpperCase()
                    : 'U',
                style: const TextStyle(
                  color: Color(0xFFE90058),
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile?.fullName ?? 'Usuario',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(profile?.email ?? sessionEmail),
                  const SizedBox(height: 4),
                  Text(profile?.phone ?? 'Sin telefono'),
                ],
              ),
            ),
            FilledButton.tonal(
              onPressed: onEdit,
              child: const Text('Editar'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileSectionCard extends StatelessWidget {
  const _ProfileSectionCard({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionGrid extends StatelessWidget {
  const _ActionGrid({required this.items});

  final List<_ActionItem> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: items
          .map(
            (item) => SizedBox(
              width: (MediaQuery.of(context).size.width - 52) / 2,
              child: _ActionTile(item: item),
            ),
          )
          .toList(),
    );
  }
}

class _ActionItem {
  const _ActionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.item});

  final _ActionItem item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(item.icon, color: const Color(0xFFE90058)),
            const SizedBox(height: 10),
            Text(item.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(item.subtitle, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? Colors.red : const Color(0xFF18213A);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(label, style: TextStyle(color: color)),
      onTap: onTap,
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.title,
    required this.items,
  });

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text('• $item'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7FB),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium,
      ),
    );
  }
}
