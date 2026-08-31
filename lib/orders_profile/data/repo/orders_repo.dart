import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/order_model.dart';

class OrdersRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> placeOrder(OrderModel order) async {
    await _firestore.collection('orders').add(order.toMap());
  }

  Future<List<OrderModel>> getUserOrders(String uid) async {
    final snapshot = await _firestore
        .collection('orders')
        .where('uid', isEqualTo: uid)
        .orderBy('date', descending: true)
        .get();

    return snapshot.docs.map((doc) => OrderModel.fromMap(doc.data())).toList();
  }
}