import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/wishlist_cubit.dart';
import '../cubit/wishlist_state.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        backgroundColor: const Color.fromARGB(255, 50, 58, 58),
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          if (state is WishlistLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color.fromARGB(255, 1, 99, 68)),
            );
          } else if (state is WishlistError) {
            return Center(child: Text(state.error));
          } else if (state is WishlistLoaded) {
            if (state.wishlistItems.isEmpty) {
              return const Center(
                child: Text('Your Wishlist is Empty', style: TextStyle(fontSize: 18)),
              );
            }

            return ListView.builder(
              itemCount: state.wishlistItems.length,
              itemBuilder: (context, index) {
                final item = state.wishlistItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.network(item.image, width: 60, height: 60, fit: BoxFit.cover),
                    title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(
                      '\$${item.price}',
                      style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.redAccent),
                      onPressed: () {
                        WishlistCubit.get(context).toggleWishlist(item);
                      },
                    ),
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