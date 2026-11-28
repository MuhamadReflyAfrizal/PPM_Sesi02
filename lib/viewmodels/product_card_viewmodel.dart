import "../models/product_item.dart";

class ProductCardViewModel {
  final ProductItem product;
  bool isFavorite = false;
  int likeCount;
  int quantity = 1;

  ProductCardViewModel(this.product) : likeCount = product.initialLikes;

  int get totalPrice => product.unitPrice * quantity;

  void toggleFavorite() {
    isFavorite = !isFavorite;
    if (isFavorite) {
      likeCount += 1;
    } else {
      likeCount = likeCount > 0 ? likeCount - 1 : 0;
    }
  }

  void incrementQuantity() {
    quantity += 1;
  }

  void decrementQuantity() {
    if (quantity > 1) {
      quantity -= 1;
    }
  }

  static String formatRupiah(int amount) {
    // Format as Rp 450.000
    final formatted = amount.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.');
    return 'Rp $formatted';
  }
}
