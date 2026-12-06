import 'package:flutter/material.dart';

import '../state/cart.dart';
import '../widgets/product_image.dart';

class CartScreen extends StatelessWidget {
  static const routeName = '/cart';

  const CartScreen({super.key});

  // Simülasyon: gerçek ödeme yapılmaz.
  // Ekranın ortasında "Siparişiniz alındı" penceresi gösterilir.
  Future<void> _completeOrder(BuildContext context) async {
    final cart = Cart.instance;
    final total = cart.total;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          icon: const CircleAvatar(
            radius: 32,
            backgroundColor: Color(0xFFDCFCE7),
            child: Icon(Icons.check_rounded, color: Colors.green, size: 40),
          ),
          title: const Text('Siparişiniz alındı'),
          content: Text(
            'Toplam ₺${total.toStringAsFixed(2)} tutarındaki siparişiniz '
            'hazırlanıyor. Teşekkür ederiz.',
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Alışverişe devam et'),
            ),
          ],
        );
      },
    );

    // Pencere kapanınca sepet boşaltılır ve ana sayfaya dönülür
    cart.clear();
    if (context.mounted) {
      Navigator.popUntil(context, (route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = Cart.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Sepet')),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 12),
                  const Text('Sepetin boş',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Alışverişe başlamak için ürün ekleyebilirsin',
                      style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: cart.items.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              final product = cart.items[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 56,
                    height: 56,
                    child: ProductImage(path: product.image),
                  ),
                ),
                title: Text(product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${product.tagline}\n${product.formattedPrice}'),
                isThreeLine: true,
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () => cart.remove(product),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Toplam',
                          style: TextStyle(fontSize: 16)),
                      Text(
                        '₺${cart.total.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                          backgroundColor: Colors.black),
                      onPressed: cart.isEmpty
                          ? null
                          : () => _completeOrder(context),
                      child: const Text('Siparişi tamamla'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
