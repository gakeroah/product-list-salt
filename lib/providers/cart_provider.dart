import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

enum SortOption { defaultSort, highestPrice, lowestPrice, name }

class CartProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Product> _displayedProducts = [];
  final Map<int, int> _quantities = {};
  bool _isLoading = true;
  bool _isSortMenuOpen = false;
  SortOption _currentSort = SortOption.defaultSort;

  List<Product> get products => _displayedProducts;
  bool get isLoading => _isLoading;
  bool get isSortMenuOpen => _isSortMenuOpen;
  SortOption get currentSort => _currentSort;

  int get totalPrice {
    int total = 0;
    _quantities.forEach((id, qty) {
      final product = _products.firstWhere((p) => p.id == id);
      total += product.price * qty;
    });
    return total;
  }

  int get totalItems {
    int count = 0;
    for (var qty in _quantities.values) {
      count += qty;
    }
    return count;
  }

  int getQuantity(int productId) => _quantities[productId] ?? 0;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('https://dummyjson.com/products'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> productList = data['products'];
        _products = productList.map((item) => Product.fromJson(item)).toList();
        _displayedProducts = List.from(_products);
      } else {
        debugPrint("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error fetching: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleSortMenu() {
    _isSortMenuOpen = !_isSortMenuOpen;
    notifyListeners();
  }

  void closeSortMenu() {
    if (_isSortMenuOpen) {
      _isSortMenuOpen = false;
      notifyListeners();
    }
  }

  void setSort(SortOption option) {
    _currentSort = option;
    switch (option) {
      case SortOption.highestPrice:
        _displayedProducts.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.lowestPrice:
        _displayedProducts.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.name:
        _displayedProducts.sort((a, b) => a.title.compareTo(b.title));
        break;
      case SortOption.defaultSort:
        _displayedProducts.sort((a, b) => a.id.compareTo(b.id));
        break;
    }
    closeSortMenu();
  }

  void incrementQuantity(int productId, int maxStock) {
    int current = _quantities[productId] ?? 0;
    if (current < maxStock) {
      _quantities[productId] = current + 1;
      closeSortMenu();
      notifyListeners();
    }
  }

  void decrementQuantity(int productId) {
    int current = _quantities[productId] ?? 0;
    if (current > 0) {
      _quantities[productId] = current - 1;
      if (_quantities[productId] == 0) {
        _quantities.remove(productId);
      }
      closeSortMenu();
      notifyListeners();
    }
  }

  void resetCart() {
    _quantities.clear();
    closeSortMenu();
    notifyListeners();
  }

  void completeCheckout() {
    closeSortMenu();
  }
}