import '../models/cart_item.dart';
import '../models/product.dart';

class CartStore {
  static final List<CartItem> items = [];

  static void add(Product product) {
    final index = items.indexWhere((e) => e.product.id == product.id);
    if (index == -1) {
      items.add(CartItem(product: product, quantity: 1));
    } else {
      items[index].quantity++;
    }
  }

  static void remove(Product product) {
    items.removeWhere((e) => e.product.id == product.id);
  }

  static double totalPrice() {
    double total = 0;
    for (final item in items) {
      total += item.product.price * item.quantity;
    }
    return total;
  }
}