
import 'package:flutter/material.dart';
import '../models/service.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, Service> _services = {};
  final Map<String, int> _items = {};

  Map<String, int> get items => Map.unmodifiable(_items);

  Service? getService(String id) => _services[id];

  int get totalItems {
    return _items.values.fold(0, (sum, quantity) => sum + quantity);
  }

  int get totalPrice {
    int total = 0;

    _items.forEach((id, quantity) {
      final service = _services[id];

      if (service != null) {
        total += service.price * quantity;
      }
    });

    return total;
  }

  void addToCart(Service service) {
    _services[service.id] = service;

    _items.update(
      service.id,
      (quantity) => quantity + 1,
      ifAbsent: () => 1,
    );

    notifyListeners();
  }

  void updateQuantity(String serviceId, int quantity) {
    if (quantity <= 0) {
      _items.remove(serviceId);
      _services.remove(serviceId);
    } else {
      _items[serviceId] = quantity;
    }

    notifyListeners();
  }

  void removeFromCart(String serviceId) {
    _items.remove(serviceId);
    _services.remove(serviceId);

    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _services.clear();

    notifyListeners();
  }
}
