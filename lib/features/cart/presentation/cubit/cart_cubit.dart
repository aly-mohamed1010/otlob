import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/models/product_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  List<ProductModel> cartItems = [];

  void addToCart(ProductModel product) {
    cartItems.add(product);
    emit(CartUpdated(cartItems: List.from(cartItems), totalPrice: _calculateTotal()));
  }

  void removeFromCart(ProductModel product) {
    cartItems.remove(product);
    if (cartItems.isEmpty) {
      emit(CartInitial());
    } else {
      emit(CartUpdated(cartItems: List.from(cartItems), totalPrice: _calculateTotal()));
    }
  }

  void clearCart() {
    cartItems.clear();
    emit(CartInitial());
  }

  num _calculateTotal() {
    num total = 0;
    for (var item in cartItems) {
      total += item.price ?? 0;
    }
    return total;
  }
}
