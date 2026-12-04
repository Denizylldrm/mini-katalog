import 'package:flutter/material.dart';
import '../models/product.dart';
import 'detail.dart';

class Catalog extends StatefulWidget {
  final List<Product> products;
  const Catalog({super.key, required this.products});
  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {
  String query = '';
  final cart = <Product, int>{};
  int get count => cart.values.fold(0, (a, b) => a + b);

  Future<void> openProduct(Product product) async {
    final added = await Navigator.push<Product>(
      context,
      MaterialPageRoute(
        settings: RouteSettings(name: '/product', arguments: product),
        builder: (_) => const ProductDetail(),
      ),
    );
    if (added == null || !mounted) return;
    setState(() => cart.update(added, (n) => n + 1, ifAbsent: () => 1));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${added.name} sepete eklendi.'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void openCart() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                'Sepetim · $count ürün',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            if (cart.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text('Sepetiniz boş.'),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: cart.length,
                  itemBuilder: (_, index) {
                    final entry = cart.entries.elementAt(index);
                    return ListTile(
                      leading: Image.asset(entry.key.asset, width: 46),
                      title: Text(entry.key.name),
                      subtitle: Text(entry.key.price),
                      trailing: Text('${entry.value} adet'),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = widget.products
        .where((p) => p.name.toLowerCase().contains(query.trim().toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Katalog'),
        actions: [
          IconButton(
            tooltip: 'Sepetim',
            onPressed: openCart,
            icon: Badge(
              label: Text('$count'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            sliver: SliverList.list(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/banner.png',
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  onChanged: (value) => setState(() => query = value),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    labelText: 'Ürün ara',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Ürünler (${visible.length})',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
          if (visible.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('Aramanızla eşleşen ürün bulunamadı.'),
              ),
            )
          else
            SliverToBoxAdapter(
              child: GridView.builder(
                shrinkWrap: true,
                primary: false,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(12),
                itemCount: visible.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 245,
                  mainAxisExtent: 206,
                ),
                itemBuilder: (_, i) {
                  final p = visible[i];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    color: Colors.white,
                    child: InkWell(
                      onTap: () => openProduct(p),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Center(
                                child: Image.asset(
                                  p.asset,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              p.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              p.price,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

