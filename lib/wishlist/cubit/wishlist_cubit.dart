import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/wishlist_model.dart';
import '../data/repo/wishlist_repo_db.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final WishlistRepoDb _repo = WishlistRepoDb();

  WishlistCubit() : super(WishlistInitial());

  static WishlistCubit get(context) => BlocProvider.of(context);

  void getWishlist() async {
    emit(WishlistLoading());
    try {
      final items = await _repo.getWishlistItems();
      emit(WishlistLoaded(items));
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }

  void toggleWishlist(WishlistModel item) async {
    try {
      await _repo.toggleWishlist(item);
      getWishlist(); 
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }

  bool isInWishlist(int id) {
    if (state is WishlistLoaded) {
      final items = (state as WishlistLoaded).wishlistItems;
      return items.any((element) => element.id == id);
    }
    return false;
  }
}