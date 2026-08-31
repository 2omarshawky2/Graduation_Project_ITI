import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../../cart/data/model/cart_model.dart';

class OrderModel {
  final String uid;
  final List<CartModel> items;
  final double totalPrice;
  final DateTime date;

  OrderModel({
    required this.uid,
    required this.items,
    required this.totalPrice,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'items': items.map((e) => e.toMap()).toList(),
      'totalPrice': totalPrice,
      'date': Timestamp.fromDate(date), 
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      uid: map['uid'],
      totalPrice: map['totalPrice'],
      date: (map['date'] as Timestamp).toDate(), 
      items: (map['items'] as List).map((item) => CartModel.fromMap(item)).toList(), 
    );
  }
}