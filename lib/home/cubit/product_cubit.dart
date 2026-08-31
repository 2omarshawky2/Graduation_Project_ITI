import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:test_8/home/data/Model_API_Data.dart';
import 'product_state.dart';

class ProductsCubit extends Cubit<ProductsStates> {
  ProductsCubit() : super(ProductsInitialState());

  static ProductsCubit get(context) => BlocProvider.of(context);

  List<ModelApiData> data = [];
  List<ModelApiData> filteredData = [];
  List categories = [];
  final PageController pageController = PageController(viewportFraction: 0.4);
  Timer? timer;
  int currentPage = 0;

  void getdata() async {
    emit(ProductsLoadingState());
    try {
      var response = await http.get(
        Uri.parse("https://dummyjson.com/products"),
      );
      var responseBody = jsonDecode(response.body);
      data = List<ModelApiData>.from(responseBody['products'] .map((product) => ModelApiData.fromjon(product)), );
      filteredData = data;

      var catResponse = await http.get(
        Uri.parse("https://api.escuelajs.co/api/v1/categories"),
      );
      var allCategories = jsonDecode(catResponse.body);
      List targetIds = [2, 3, 4, 5, 487];
      categories = allCategories
          .where((cat) => targetIds.contains(cat['id']))
          .toList();

      startTimer();
      emit(ProductsSuccessState());
    } catch (e) {
      print(e.toString());
      emit(ProductsError("Error", message: e.toString()));
    }
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 3), (Timer t) {
      if (currentPage < categories.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }
      if (pageController.hasClients) {
        pageController.animateToPage(
          currentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void searchProducts(String value) {
    filteredData = data
        .where(
          (product) =>
              product.category.toLowerCase().contains(value.toLowerCase())||
              product.title.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    emit(ProductsSuccessState());
  }

  void isFavorite(int index) {
    filteredData[index].isFavorite = !filteredData[index].isFavorite;
    emit(ProductsSuccessState());
  }
}
