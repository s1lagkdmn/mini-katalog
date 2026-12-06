import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../state/cart.dart';
import '../utils/text_utils.dart';
import '../widgets/product_card.dart';
import '../widgets/promo_banner.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductRepository _repository = ProductRepository();

  List<Product> _allProducts = [];
  String _query = '';
  String _selectedCategory = 'Tümü';
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      final products = await _repository.getProducts();
      setState(() {
        _allProducts = products;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Ürünler yüklenemedi';
        _loading = false;
      });
    }
  }

  List<String> get _categories {
    final set = _allProducts.map((p) => p.category).toSet();
    return ['Tümü', ...set];
  }

  // Basit arama ve filtreleme
  // Ürün adı, kısa açıklama ve kategori içinde arar.
  // Türkçe harfler ve büyük/küçük harf farkı önemsenmez.
  List<Product> get _filteredProducts {
    final query = normalizeForSearch(_query);
    return _allProducts.where((p) {
      final searchText =
          normalizeForSearch('${p.name} ${p.tagline} ${p.category}');
      final matchesQuery = query.isEmpty || searchText.contains(query);
      final matchesCategory =
          _selectedCategory == 'Tümü' || p.category == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NovaStore',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
        ),
        actions: [
          // Sepetteki ürün sayısı değişince sadece bu kısım yenilenir
          ListenableBuilder(
            listenable: Cart.instance,
            builder: (context, _) {
              return IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, CartScreen.routeName),
                icon: Badge(
                  isLabelVisible: Cart.instance.count > 0,
                  label: Text('${Cart.instance.count}'),
                  child: const Icon(Icons.shopping_bag_outlined),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(child: Text(_error!));
    }

    final products = _filteredProducts;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Text(
                'Sana uygun ürünü bul.',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Ürün ara',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const PromoBanner(),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    return ChoiceChip(
                      label: Text(category),
                      selected: category == _selectedCategory,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
            ]),
          ),
        ),
        if (products.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('Aramana uygun ürün bulunamadı')),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    onTap: () => Navigator.pushNamed(
                      context,
                      ProductDetailScreen.routeName,
                      arguments: product, // Route Arguments
                    ),
                  );
                },
                childCount: products.length,
              ),
            ),
          ),
      ],
    );
  }
}
