import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CartProvider>(context);
    final qty = provider.getQuantity(product.id);
    final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(product.thumbnail),
                  fit: BoxFit.cover,
                )
            ),
          ),
          const SizedBox(width: 16),
          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  currencyFormatter.format(product.price),
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                Text(
                  "Stock: ${product.stock}",
                  style: const TextStyle(color: Colors.grey, fontSize: 10),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _buildButton(
                icon: Icons.remove,
                isEnabled: qty > 0,
                onTap: () => provider.decrementQuantity(product.id),
              ),
              SizedBox(
                width: 40,
                child: Center(
                  child: Text(
                    "$qty",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              _buildButton(
                icon: Icons.add,
                isEnabled: qty < product.stock,
                onTap: () => provider.incrementQuantity(product.id, product.stock),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildButton({required IconData icon, required bool isEnabled, required VoidCallback onTap}) {
    return InkWell(
      onTap: isEnabled ? onTap : null,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isEnabled ? const Color(0xFF263238) : Colors.grey[300],
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, color: Colors.white, size: 16),
      ),
    );
  }
}