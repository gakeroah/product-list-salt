import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class SortMenu extends StatelessWidget {
  const SortMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CartProvider>(context);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.sort, size: 20),
                  SizedBox(width: 8),
                  Text("Sort By:"),
                ],
              ),
              InkWell(
                onTap: () => provider.toggleSortMenu(),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Text(_getSortLabel(provider.currentSort)),
                      const Icon(Icons.keyboard_arrow_down, size: 16),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        // The Dropdown Content
        if (provider.isSortMenuOpen)
          Container(
            color: Colors.white,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSortItem(context, "Default", SortOption.defaultSort),
                _buildSortItem(context, "Highest Price", SortOption.highestPrice),
                _buildSortItem(context, "Lowest Price", SortOption.lowestPrice),
                _buildSortItem(context, "Name", SortOption.name),
              ],
            ),
          )
      ],
    );
  }

  String _getSortLabel(SortOption option) {
    switch (option) {
      case SortOption.highestPrice: return "Highest Price";
      case SortOption.lowestPrice: return "Lowest Price";
      case SortOption.name: return "Name";
      default: return "Default";
    }
  }

  Widget _buildSortItem(BuildContext context, String label, SortOption option) {
    return InkWell(
      onTap: () => Provider.of<CartProvider>(context, listen: false).setSort(option),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(label),
      ),
    );
  }
}