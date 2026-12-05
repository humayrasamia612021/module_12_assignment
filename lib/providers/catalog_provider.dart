import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CatalogProvider extends ChangeNotifier {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<String> get categories {
    final uniqueCategories =
    allProducts.map((product) => product.category).toSet().toList();

    return ['All', ...uniqueCategories];
  }

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();

    return allProducts.where((product) {
      final matchesSearch =
          query.isEmpty || product.name.toLowerCase().contains(query);

      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void setSearchQuery(String value) {
    if (_searchQuery == value) return;

    _searchQuery = value;
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;

    _selectedCategory = category;
    notifyListeners();
  }
}