import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/mock_data.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = mockProducts;
  final Set<String> _wishlistIds = {};

  String _searchQuery = '';
  String _selectedCategory = 'All';
  String _selectedBrand = 'All';
  String _sortBy = 'Popular';

  List<Product> get products {
    List<Product> filtered = [..._products];

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) {
        return p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            p.brand.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    if (_selectedCategory != 'All') {
      filtered = filtered.where((p) => p.category == _selectedCategory).toList();
    }

    if (_selectedBrand != 'All') {
      filtered = filtered.where((p) => p.brand == _selectedBrand).toList();
    }

    if (_sortBy == 'Price Low') {
      filtered.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortBy == 'Price High') {
      filtered.sort((a, b) => b.price.compareTo(a.price));
    } else if (_sortBy == 'Rating') {
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return filtered;
  }

  List<String> get categories => ['All', 'Ultrabook', 'Business', 'Gaming', 'Budget'];
  List<String> get brands => ['All', 'Apple', 'Dell', 'ASUS', 'HP'];
  List<String> get sortOptions => ['Popular', 'Price Low', 'Price High', 'Rating'];

  String get selectedCategory => _selectedCategory;
  String get selectedBrand => _selectedBrand;
  String get sortBy => _sortBy;

  bool isWishlisted(String productId) => _wishlistIds.contains(productId);

  List<Product> get wishlist =>
      _products.where((p) => _wishlistIds.contains(p.id)).toList();

  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setBrand(String brand) {
    _selectedBrand = brand;
    notifyListeners();
  }

  void setSort(String sort) {
    _sortBy = sort;
    notifyListeners();
  }

  void toggleWishlist(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }
}
