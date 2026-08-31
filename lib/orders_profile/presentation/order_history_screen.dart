import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_8/orders_profile/cubit/orders_state.dart';
import '../cubit/orders_cubit.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  @override
  void initState() {
    super.initState();
    OrdersCubit.get(context).getOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History'),
        backgroundColor: const Color.fromARGB(255, 50, 58, 58),
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<OrdersCubit, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color.fromARGB(255, 1, 99, 68)),
            );
          } else if (state is OrdersError) {
            return Center(child: Text(state.error));
          } else if (state is OrdersLoaded) {
            if (state.orders.isEmpty) {
              return const Center(
                child: Text('No orders found.', style: TextStyle(fontSize: 18)),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: state.orders.length,
              itemBuilder: (context, index) {
                final order = state.orders[index];
                final date = '${order.date.day}/${order.date.month}/${order.date.year}';

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ExpansionTile(
                    title: Text(
                      'Order on $date',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Total: \$${order.totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                    children: order.items.map((item) {
                      return ListTile(
                        leading: Image.network(item.image, width: 50, height: 50, fit: BoxFit.cover),
                        title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        trailing: Text('${item.quantity}x  \$${item.price}'),
                      );
                    }).toList(),
                  ),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}