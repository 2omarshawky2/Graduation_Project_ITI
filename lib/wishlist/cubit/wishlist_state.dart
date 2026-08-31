import '../data/model/wishlist_model.dart';

abstract class WishlistState {}

class WishlistInitial extends WishlistState {}

class WishlistLoading extends WishlistState {}

class WishlistLoaded extends WishlistState {
  final List<WishlistModel> wishlistItems;
  WishlistLoaded(this.wishlistItems);
}

class WishlistError extends WishlistState {
  final String error;
  WishlistError(this.error);
}