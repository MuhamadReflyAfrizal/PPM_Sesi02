/// Immutable product item model.
class ProductItem {
  final String id;
  final String name;
  final String category;
  final int unitPrice;
  final int initialLikes;
  final String promoBannerText;

  const ProductItem({
    required this.id,
    required this.name,
    required this.category,
    required this.unitPrice,
    required this.initialLikes,
    required this.promoBannerText,
  });

  factory ProductItem.sample() => const ProductItem(
        id: 'prod-001',
        name: 'Headphone Wireless Studio Pro',
        category: 'Elektronik & Audio',
        unitPrice: 450000,
        initialLikes: 128,
        promoBannerText: 'PROMO 25% OFF',
      );
}
