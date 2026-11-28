import 'package:flutter/material.dart';
import '../../models/product_item.dart';
import '../../viewmodels/product_card_viewmodel.dart';

class ProductCard extends StatefulWidget {
  final ProductItem product;

  const ProductCard({Key? key, required this.product}) : super(key: key);

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late final ProductCardViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ProductCardViewModel(widget.product);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visual + Promo Banner
            Stack(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.blue.shade100, Colors.blue.shade200]),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Icon(Icons.headphones_rounded, size: 72),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      widget.product.promoBannerText,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Metadata & Favorite
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Category chip
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(widget.product.category),
                ),
                // Product name
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      widget.product.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                // Favorite button and like count
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        _viewModel.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: _viewModel.isFavorite ? Colors.red : null,
                      ),
                      onPressed: () {
                        setState(() {
                          _viewModel.toggleFavorite();
                        });
                      },
                    ),
                    Text(_viewModel.likeCount.toString()),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Price & Quantity controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Harga: ${ProductCardViewModel.formatRupiah(widget.product.unitPrice)}'),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: _viewModel.quantity > 1
                          ? () {
                              setState(() {
                                _viewModel.decrementQuantity();
                              });
                            }
                          : null,
                    ),
                    Text(_viewModel.quantity.toString()),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () {
                        setState(() {
                          _viewModel.incrementQuantity();
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Total price
            Text('Total Harga: ${ProductCardViewModel.formatRupiah(_viewModel.totalPrice)}'),
            const SizedBox(height: 12),
            // Add to Cart button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Tambah ke Keranjang'),
                onPressed: () {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Ditambahkan: ${widget.product.name} x${_viewModel.quantity} (${ProductCardViewModel.formatRupiah(_viewModel.totalPrice)})',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
