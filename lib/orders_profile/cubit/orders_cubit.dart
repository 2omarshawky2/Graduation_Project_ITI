import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/model/order_model.dart';
import '../data/repo/orders_repo.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepo _repo = OrdersRepo();

  OrdersCubit() : super(OrdersInitial());

  static OrdersCubit get(context) => BlocProvider.of(context);

  Future<void> checkout(OrderModel order) async {
    emit(OrdersLoading());
    try {
      await _repo.placeOrder(order);
      emit(OrdersSuccess());
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }

  Future<void> getOrders() async {
    emit(OrdersLoading());
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final orders = await _repo.getUserOrders(user.uid);
        emit(OrdersLoaded(orders));
      } else {
        emit(OrdersError("User not logged in"));
      }
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
}