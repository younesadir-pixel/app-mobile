import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projet/theme/app_colors.dart';
import 'package:projet/widgets/app_widgets.dart';

class ProductItem {
  const ProductItem({
    required this.name,
    required this.price,
    required this.category,
    required this.icon,
    required this.gradient,
  });

  final String name;
  final double price;
  final String category;
  final IconData icon;
  final List<Color> gradient;
}

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final _searchController = TextEditingController();
  final List<ProductItem> _cart = [];
  String _filter = 'Tous';

  static const _products = [
    ProductItem(
      name: 'Casque Pro X',
      price: 129.99,
      category: 'Audio',
      icon: Icons.headphones_rounded,
      gradient: [Color(0xFF7C5CFF), Color(0xFF5B8DEF)],
    ),
    ProductItem(
      name: 'Montre Smart',
      price: 249.00,
      category: 'Tech',
      icon: Icons.watch_rounded,
      gradient: [Color(0xFF5CE1E6), Color(0xFF3DDC97)],
    ),
    ProductItem(
      name: 'Sac Urban',
      price: 79.50,
      category: 'Mode',
      icon: Icons.backpack_rounded,
      gradient: [Color(0xFFFF6B9D), Color(0xFFFF8E53)],
    ),
    ProductItem(
      name: 'Lampe LED',
      price: 45.00,
      category: 'Maison',
      icon: Icons.light_rounded,
      gradient: [Color(0xFFFFD93D), Color(0xFFFF8E53)],
    ),
    ProductItem(
      name: 'Clavier Méca',
      price: 159.99,
      category: 'Tech',
      icon: Icons.keyboard_rounded,
      gradient: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
    ),
    ProductItem(
      name: 'Bouteille Iso',
      price: 29.90,
      category: 'Sport',
      icon: Icons.water_drop_rounded,
      gradient: [Color(0xFF3DDC97), Color(0xFF5CE1E6)],
    ),
  ];

  List<ProductItem> get _filtered {
    final query = _searchController.text.toLowerCase();
    return _products.where((p) {
      final matchesFilter = _filter == 'Tous' || p.category == _filter;
      final matchesSearch =
          query.isEmpty || p.name.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  double get _cartTotal =>
      _cart.fold(0, (sum, item) => sum + item.price);

  void _addToCart(ProductItem product) {
    HapticFeedback.lightImpact();
    setState(() => _cart.add(product));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.backgroundMid,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        duration: const Duration(seconds: 1),
        content: Text(
          '${product.name} ajouté au panier',
          style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['Tous', ..._products.map((p) => p.category).toSet()];

    return FeatureScaffold(
      title: 'Produits',
      floatingActionButton: _cart.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                showModalBottomSheet<void>(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (ctx) => GlassContainer(
                    padding: const EdgeInsets.all(24),
                    borderRadius: 28,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Panier (${_cart.length} articles)',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Total : ${_cartTotal.toStringAsFixed(2)} €',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: AppColors.accentEnd,
                          ),
                        ),
                        const SizedBox(height: 20),
                        PrimaryButton(
                          label: 'Commander',
                          icon: Icons.shopping_cart_checkout_rounded,
                          onPressed: () {
                            Navigator.pop(ctx);
                            setState(() => _cart.clear());
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
              label: Text('${_cart.length} • ${_cartTotal.toStringAsFixed(0)}€'),
              icon: const Icon(Icons.shopping_cart_rounded),
            ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: GlassContainer(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              borderRadius: 18,
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                style: GoogleFonts.plusJakartaSans(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Rechercher un produit...',
                  hintStyle: GoogleFonts.plusJakartaSans(
                    color: AppColors.textMuted,
                  ),
                  prefixIcon: const Icon(Icons.search_rounded,
                      color: AppColors.accentEnd),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final cat = categories.elementAt(i);
                final selected = _filter == cat;
                return GestureDetector(
                  onTap: () => setState(() => _filter = cat),
                  child: GlassContainer(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    borderRadius: 16,
                    gradient: selected
                        ? LinearGradient(
                            colors: [
                              AppColors.accentStart.withValues(alpha: 0.4),
                              AppColors.accentEnd.withValues(alpha: 0.2),
                            ],
                          )
                        : null,
                    child: Text(
                      cat,
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              itemCount: _filtered.length,
              itemBuilder: (context, index) {
                final product = _filtered[index];
                return _ProductTile(
                  product: product,
                  onAdd: () => _addToCart(product),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product, required this.onAdd});

  final ProductItem product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(14),
      borderRadius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientIconBox(
            icon: product.icon,
            gradient: product.gradient,
            size: 44,
          ),
          const Spacer(),
          Text(
            product.category,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            product.name,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '${product.price.toStringAsFixed(2)} €',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.accentEnd,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onAdd,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(colors: product.gradient),
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
