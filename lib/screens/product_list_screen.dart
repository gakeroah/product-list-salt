import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';
import '../widgets/custom_loader.dart';
import '../widgets/sort_menu.dart';
import '../widgets/product_item.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<CartProvider>(context, listen: false).fetchProducts()
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const CustomHeader(),
          Expanded(
            child: Consumer<CartProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const CustomLoader();
                }

                return Column(
                  children: [
                    const SortMenu(),
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: provider.products.length,
                        itemBuilder: (context, index) {
                          return ProductItem(product: provider.products[index]);
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const CustomFooter(),
        ],
      ),
    );
  }
}