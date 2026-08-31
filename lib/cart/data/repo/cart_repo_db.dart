import 'package:sqflite/sqflite.dart';
import '../../../core/database/sqflite_helper.dart';
import '../model/cart_model.dart';

class CartRepoDb {
  final SqfliteHelper _sqfliteHelper = SqfliteHelper();

  Future<void> addToCart(CartModel cartItem) async {
    Database? db = await _sqfliteHelper.db;
    
    List<Map<String, dynamic>> existingItem = await db!.query(
      'cart',
      where: 'id = ?',
      whereArgs: [cartItem.id],
    );

    if (existingItem.isNotEmpty) {
      int currentQuantity = existingItem.first['quantity'];
      await db.update(
        'cart',
        {'quantity': currentQuantity + 1},
        where: 'id = ?',
        whereArgs: [cartItem.id],
      );
    } else {
      await db.insert('cart', cartItem.toMap());
    }
  }

  Future<List<CartModel>> getCartItems() async {
    Database? db = await _sqfliteHelper.db;
    List<Map<String, dynamic>> maps = await db!.query('cart');
    return maps.map((map) => CartModel.fromMap(map)).toList();
  }

  Future<void> updateQuantity(int id, int newQuantity) async {
    Database? db = await _sqfliteHelper.db;
    if (newQuantity > 0) {
      await db!.update(
        'cart',
        {'quantity': newQuantity},
        where: 'id = ?',
        whereArgs: [id],
      );
    } else {
      await removeFromCart(id);
    }
  }

  Future<int> removeFromCart(int id) async {
    Database? db = await _sqfliteHelper.db;
    return await db!.delete('cart', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearCart() async {
    Database? db = await _sqfliteHelper.db;
    await db!.delete('cart');
  }
}