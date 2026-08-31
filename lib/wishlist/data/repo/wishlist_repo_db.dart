import 'package:sqflite/sqflite.dart';
import '../../../core/database/sqflite_helper.dart';
import '../model/wishlist_model.dart';

class WishlistRepoDb {
  final SqfliteHelper _sqfliteHelper = SqfliteHelper();

  Future<void> toggleWishlist(WishlistModel item) async {
    Database? db = await _sqfliteHelper.db;
    
    List<Map<String, dynamic>> existing = await db!.query(
      'wishlist',
      where: 'id = ?',
      whereArgs: [item.id],
    );

    if (existing.isNotEmpty) {
      await db.delete('wishlist', where: 'id = ?', whereArgs: [item.id]);
    } else {
      await db.insert('wishlist', item.toMap());
    }
  }

  Future<List<WishlistModel>> getWishlistItems() async {
    Database? db = await _sqfliteHelper.db;
    List<Map<String, dynamic>> maps = await db!.query('wishlist');
    return maps.map((map) => WishlistModel.fromMap(map)).toList();
  }
}