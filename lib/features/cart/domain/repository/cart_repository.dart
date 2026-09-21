import 'package:ecommerce_c19/features/cart/domain/entity/cart.dart';
import 'package:ecommerce_c19/features/network/api_result.dart';

abstract class CartRepository {
  Future<ApiResult<Cart>> getCart();
  Future<ApiResult<Cart>> addToCart(String productId);
  Future<ApiResult<Cart>> updateCartQty(String productId, int qty);
  Future<ApiResult<Cart>> removeFromCart(String productId);
}