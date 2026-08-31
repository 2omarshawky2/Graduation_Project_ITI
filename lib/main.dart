import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:test_8/firebase_options.dart';
import 'package:test_8/home/presentation/products_screen.dart';
import 'package:test_8/login/presentaion/login_screen.dart';
import 'package:test_8/home/cubit/product_cubit.dart'; 
import 'package:test_8/cart/cubit/cart_cubit.dart'; 
import 'package:test_8/orders_profile/cubit/orders_cubit.dart';
import 'package:test_8/wishlist/cubit/wishlist_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print("Firebase is already initialized");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductsCubit()..getdata()),
        BlocProvider(create: (context) => CartCubit()..getCart()),
        BlocProvider(create: (context) => OrdersCubit()),
        BlocProvider(create: (context) => WishlistCubit()..getWishlist()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        home: user != null ? const productsScreen() : const LoginScreen(),
      ),
    );
  }
}