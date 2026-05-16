import 'package:coffee_shop/models/coffe_model.dart';
import 'package:flutter/material.dart';

class CartItem {
  final Coffee coffee;
  int quantity;

  CartItem({required this.coffee, this.quantity = 1});
}

class CoffeeProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];
  final List<Coffee> _favoriteItems = [];

  List<CartItem> get cartItems => _cartItems;
  List<Coffee> get favoriteItems => _favoriteItems;

  // Cart Methods
  void addToCart(Coffee coffee) {
    // Check if item already exists in cart
    int index = _cartItems.indexWhere((item) => item.coffee.name == coffee.name);
    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartItem(coffee: coffee));
    }
    notifyListeners();
  }

  void removeFromCart(Coffee coffee) {
    _cartItems.removeWhere((item) => item.coffee.name == coffee.name);
    notifyListeners();
  }

  void incrementQuantity(Coffee coffee) {
    int index = _cartItems.indexWhere((item) => item.coffee.name == coffee.name);
    if (index != -1) {
      _cartItems[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(Coffee coffee) {
    int index = _cartItems.indexWhere((item) => item.coffee.name == coffee.name);
    if (index != -1) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  int getItemQuantity(Coffee coffee) {
    int index = _cartItems.indexWhere((item) => item.coffee.name == coffee.name);
    return index != -1 ? _cartItems[index].quantity : 0;
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  double get totalPrice {
    return _cartItems.fold(0, (sum, item) => sum + (item.coffee.price * item.quantity));
  }

  // Favorite Methods
  void toggleFavorite(Coffee coffee) {
    if (_favoriteItems.any((item) => item.name == coffee.name)) {
      _favoriteItems.removeWhere((item) => item.name == coffee.name);
    } else {
      _favoriteItems.add(coffee);
    }
    notifyListeners();
  }

  bool isFavorite(Coffee coffee) {
    return _favoriteItems.any((item) => item.name == coffee.name);
  }
}
