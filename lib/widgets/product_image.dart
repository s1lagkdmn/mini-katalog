import 'package:flutter/material.dart';

/// Görsel yolu http ile başlıyorsa internetten, değilse assets içinden yükler.
/// Görsel bulunamazsa uygulama çökmez, yerine bir ikon gösterilir.
class ProductImage extends StatelessWidget {
  final String path;
  final BoxFit fit;

  const ProductImage({super.key, required this.path, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    Widget fallback(BuildContext context, Object error, StackTrace? stack) {
      return Container(
        color: Colors.grey.shade200,
        alignment: Alignment.center,
        child: Icon(Icons.image_outlined, size: 40, color: Colors.grey.shade500),
      );
    }

    if (path.startsWith('http')) {
      return Image.network(path, fit: fit, errorBuilder: fallback);
    }
    return Image.asset(path, fit: fit, errorBuilder: fallback);
  }
}
