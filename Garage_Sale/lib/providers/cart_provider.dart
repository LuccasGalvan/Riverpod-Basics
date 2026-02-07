import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_basics/models/product.dart';

part 'cart_provider.g.dart';

//this class isnt a notifier itself, it will be used by the notifier.

//notifiers accept generic params
@riverpod
class CartNotifier extends _$CartNotifier {
  @override
  Set<Product>build(){
    return const {
      //initial state of set (empty)
    };
  }


  //methods
  void addProduct(Product p){
    if(!state.contains(p)){
      state = {...state, p}; //funny syntax, basically just creates a new set with whatever was already in there + new product p
    }
  }

  void removeProduct(Product p){
    if(state.contains(p)){
      state = state.where((product) => product.id != p.id).toSet();
    }
  }
}

/*
no longer relevant after generated provider

final cartNotifierProvider = NotifierProvider<CartNotifier, Set<Product>>(() {
  return CartNotifier(); //will return an instance of the class with its current state.
});
*/

@riverpod
int cartTotal(ref) {
  final cartProducts = ref.watch(cartProvider);

  int total = 0;

  for(Product p in cartProducts){
    total += p.price;
  }

  return total;
}