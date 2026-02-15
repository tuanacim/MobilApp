import 'package:flutter/foundation.dart';
import '../models/product.dart';

class FavoriteService extends ChangeNotifier {
  static final FavoriteService _instance = FavoriteService._internal();

  factory FavoriteService() {
    return _instance;
  }

  FavoriteService._internal();

  final List<Product> _favorites = [];

  List<Product> get favorites => List.unmodifiable(_favorites);

  int get favoriteCount => _favorites.length;

  bool isFavorite(Product product) {
    return _favorites.any((item) => item.id == product.id);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _favorites.removeWhere((item) => item.id == product.id);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  void removeFromFavorites(Product product) {
    _favorites.removeWhere((item) => item.id == product.id);
    notifyListeners();
  }
}
