part of 'cart_cubit.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<ProductModel> cartItems;
  final num totalPrice;

  CartUpdated({required this.cartItems, required this.totalPrice});
}
