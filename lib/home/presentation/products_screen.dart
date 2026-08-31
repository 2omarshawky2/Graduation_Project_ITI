import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:test_8/cart/cubit/cart_cubit.dart';
import 'package:test_8/cart/data/model/cart_model.dart';
import 'package:test_8/cart/presentation/cart_screen.dart';
import 'package:test_8/home/cubit/product_cubit.dart';
import 'package:test_8/home/cubit/product_state.dart';
import 'package:test_8/home/presentation/products_details.dart';
import 'package:test_8/login/presentaion/login_screen.dart';
import 'package:test_8/orders_profile/presentation/order_history_screen.dart';
import 'package:test_8/wishlist/cubit/wishlist_cubit.dart';
import 'package:test_8/wishlist/cubit/wishlist_state.dart';
import 'package:test_8/wishlist/data/model/wishlist_model.dart';
import 'package:test_8/wishlist/presentation/wishlist_screen.dart';

class productsScreen extends StatelessWidget {
  const productsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductsCubit()..getdata(),
      child: BlocBuilder<ProductsCubit, ProductsStates>(
        builder: (context, state) {
          
          var cubit = ProductsCubit.get(context);
 
        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 227, 227, 227),
          
          drawer: Drawer(
            backgroundColor: Colors.white,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 50, 58, 58),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_bag, size: 50, color: Colors.white),
                      SizedBox(height: 10),
                      Text(
                        'Omar Shawky Store',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.shopping_cart),
                  title: const Text('Cart', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const CartScreen()));
                  },
                ),
                
                const Divider(), 

                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('Order History', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const OrderHistoryScreen()),
                    );
                  },
                ),

                const Divider(), 

                ListTile(
                  leading: const Icon(Icons.favorite, color: Colors.redAccent),
                  title: const Text('Wishlist', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const WishlistScreen()),
                    );
                  },
                ),

                const Divider(), 
               
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text('Logout', 
                      style: TextStyle(fontSize: 18, color: Colors.red)),
                  onTap: () async {
                    await FirebaseAuth.instance.signOut();
                    await GoogleSignIn().signOut();
                    if (context.mounted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginScreen()),
                      );
                    }
                  },
                ),
              ],
            ),
          ),

          appBar: AppBar(
            backgroundColor: const Color.fromARGB(255, 50, 58, 58),
            toolbarHeight: 65,

            leading: Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(
                    Icons.menu_sharp, 
                    color: Colors.white, 
                    size: 35, 
                  ),
                  onPressed: () {
                    Scaffold.of(context).openDrawer(); 
                  },
                );
              },
            ),

            title: Container(
              width: double.infinity,
              height: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 255, 255, 255)
              ),

              child: TextField(
                onChanged: (value) => cubit.searchProducts(value), 
                textAlignVertical: TextAlignVertical.center,
                decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Search here',
                hintStyle: TextStyle(
                 fontSize: 18,
                  color: Color.fromARGB(255, 86, 101, 101),
                ),
                prefixIcon: Icon(Icons.search),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.camera_alt_outlined),
                    SizedBox(width: 10,),
                    Icon(Icons.mic),
                  ],
                    ),
                  ),
              ),
            ),
          ),
            
          body: state is ProductsLoadingState ? Center(
            child: CircularProgressIndicator()):       
                 SingleChildScrollView(
                  child: Column(
                    children: [
                     SizedBox(height: 240,
                       child: PageView.builder(
                         controller: cubit.pageController,
                         itemCount: cubit.categories.length,
                         itemBuilder: (context, index) {
                           return Container(
                             margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                             decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(10),
                               image: DecorationImage(
                               image: NetworkImage(cubit.categories[index]['image']),
                               fit: BoxFit.cover,
                                ),
                            ),

                           child: Container(
                             decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(10),
                               color: Colors.black.withValues(alpha: 0.4),
                             ),
                              child: Center(
                                child: Text(cubit.categories[index]['name'],
                                  style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  ),
                                 ),
                             ),
                           ),
                          );
                         },
                        ),
                       ),

                     GridView.builder(
                       physics: const NeverScrollableScrollPhysics(), 
                       shrinkWrap: true, 
                       padding: const EdgeInsets.all(10),
                       itemCount: cubit.filteredData.length,
                       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.7,
                       ),
                       itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductDetailsScreen(
                                    product: cubit.filteredData[index],
                                  ),
                                ),
                              );
                            },
                            child: Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [  
                                 Expanded(
                                
                                 child: Stack(
                                  children: [
                               
                                   ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                                      child: Image.network(cubit.filteredData[index].images.isNotEmpty? 
                                        cubit.filteredData[index].images[0]: "",     
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                       ),
                                    ),
                                    
                                    Positioned(
                                     top: 8,
                                     right: 8,
                                     child: BlocBuilder<WishlistCubit, WishlistState>(
                                       builder: (context, wishlistState) {
                                         final isFav = WishlistCubit.get(context).isInWishlist(cubit.filteredData[index].id);

                                         return GestureDetector(
                                           onTap: () {
                                             final product = cubit.filteredData[index];
                                             final wishlistItem = WishlistModel(
                                               id: product.id,
                                               title: product.title,
                                               price: product.price,
                                               image: product.images.isNotEmpty ? product.images[0] : "",
                                             );
                                             
                                             WishlistCubit.get(context).toggleWishlist(wishlistItem);
                                           },
                                           child: CircleAvatar(
                                             backgroundColor: Colors.white.withValues(alpha: 0.8),
                                             radius: 14,
                                             child: Icon(
                                               isFav ? Icons.favorite : Icons.favorite_border,
                                               size: 18,
                                               color: isFav ? Colors.redAccent : Colors.grey,
                                             ),
                                           ),
                                         );
                                       },
                                     ),
                                   ),
                                    
                                    Positioned(
                                     top: 45,
                                     right: 8,
                                     child: GestureDetector(
                                      onTap: () {
                                         final product = cubit.filteredData[index];

                                         final cartItem = CartModel(
                                         id: product.id, 
                                         title: product.title,
                                         price: product.price,
                                         image: product.images.isNotEmpty ? product.images[0] : "", 
                                        );
 
                                         CartCubit.get(context).addToCart(cartItem);

                                         ScaffoldMessenger.of(context).showSnackBar(
                                         SnackBar(
                                         content: Text('${product.title} added to cart!'),
                                         backgroundColor: const Color.fromARGB(255, 0, 132, 90),
                                         duration: const Duration(seconds: 1), ),);
                                         },
                                     child: CircleAvatar(
                                      backgroundColor: Colors.white.withValues(alpha: 0.8),
                                      radius: 14,
                                      
                                        
    
                                          child: Icon(
                                            Icons.add,
                                            size: 18,
                                            color:Colors.grey,
                                                ),
                                              ),
                                            ),
                                          ),

                                        ],
                                      ),
                                ),
                                   
                                    Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: Text(
                                        cubit.filteredData[index].title,
                                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    
                                    Center(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                        child: Text(
                                          "${cubit.filteredData[index].price}\$",
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                            color: Color.fromARGB(255, 18, 129, 59)
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        ),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}