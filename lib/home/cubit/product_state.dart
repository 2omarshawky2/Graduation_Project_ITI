abstract class ProductsStates {}

class ProductsInitialState extends ProductsStates {}

class ProductsLoadingState extends ProductsStates {}

class ProductsSuccessState extends ProductsStates {}

class ProductsError extends ProductsStates {
  final String message;
  ProductsError(String string, {required this.message});
  }