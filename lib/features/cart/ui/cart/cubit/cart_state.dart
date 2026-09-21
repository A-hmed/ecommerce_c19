import 'package:ecommerce_c19/features/cart/domain/entity/cart.dart';
import 'package:ecommerce_c19/features/common/utils/resource.dart';

import '../../../../commerce/domain/entity/product.dart';

class CartState {
  late Resource<Cart> cartApi;
  late List<String> productIds;

  CartState({required this.cartApi, this.productIds = const []});

  CartState.initial() {
    cartApi = Resource.initial();
    productIds = [];
  }

  CartState copyWith({Resource<Cart>? cartApi, List<String>? productIds}) {
    return CartState(
      cartApi: cartApi ?? this.cartApi,
      productIds: productIds ?? this.productIds,
    );
  }

  Product? isInCart(String productId) {
    var cart = cartApi.data;
    if (cart == null) return null;
    return cart.products[productId];
  }
}
