import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/cart_model.dart';
import '../data/repo/cart_repo_db.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepoDb _cartRepo = CartRepoDb();

  CartCubit() : super(CartInitial());

  static CartCubit get(context) => BlocProvider.of(context);

  void getCart() async {
    emit(CartLoading());
    try {
      List<CartModel> items = await _cartRepo.getCartItems();
      double total = _calculateTotal(items);
      emit(CartLoaded(cartItems: items, totalPrice: total));
    } catch (e) {
      emit(CartError(error: e.toString()));
    }
  }

  void addToCart(CartModel item) async {
    try {
      await _cartRepo.addToCart(item);
      getCart(); 
    } catch (e) {
      emit(CartError(error: e.toString()));
    }
  }

  void updateItemQuantity(int id, int newQuantity) async {
    try {
      await _cartRepo.updateQuantity(id, newQuantity);
      getCart(); 
    } catch (e) {
      emit(CartError(error: e.toString()));
    }
  }

  void removeFromCart(int id) async {
    try {
      await _cartRepo.removeFromCart(id);
      getCart();
    } catch (e) {
      emit(CartError(error: e.toString()));
    }
  }

  double _calculateTotal(List<CartModel> items) {
    double total = 0;
    for (var item in items) {
      total += (item.price * item.quantity);
    }
    return total;
  }

  void clearCart() async {
    try {
      await _cartRepo.clearCart();
      getCart(); 
    } catch (e) {
      emit(CartError(error: e.toString()));
    }
  }
}