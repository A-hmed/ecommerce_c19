import 'package:ecommerce_c19/features/cart/data/mappers/cart_mapper.dart';
import 'package:ecommerce_c19/features/cart/data/repository/cart_repository/data_sources/cart_remote_data_source.dart';
import 'package:ecommerce_c19/features/cart/domain/entity/cart.dart';
import 'package:ecommerce_c19/features/cart/domain/repository/cart_repository.dart';
import 'package:ecommerce_c19/features/network/api_result.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CartRepository)
class CartRepositoryImpl extends CartRepository {
  final CartRemoteDataSource _cartRemoteDataSource;
  final CartMapper _cartMapper;

  CartRepositoryImpl(this._cartRemoteDataSource, this._cartMapper);

  @override
  Future<ApiResult<Cart>> addToCart(String productId) async {
    var apiResult = await _cartRemoteDataSource.addToCart(productId);
    try {
      if (apiResult.isSuccess) {
        return SuccessApiResult(
          data: _cartMapper.toCart(apiResult.getData()!.cart!),
        );
      } else {
        return FailureApiResult(apiResult.getError()!);
      }
    } catch (e) {
      return FailureApiResult(ServerError());
    }
  }

  @override
  Future<ApiResult<Cart>> getCart() async {
    var apiResult = await _cartRemoteDataSource.getCart();
    try {
      if (apiResult.isSuccess) {
        return SuccessApiResult(
          data: _cartMapper.toCart(apiResult.getData()!.cart!),
        );
      } else {
        return FailureApiResult(apiResult.getError()!);
      }
    } catch (e) {
      return FailureApiResult(ServerError());
    }
  }

  @override
  Future<ApiResult<Cart>> removeFromCart(String productId) async {
    var apiResult = await _cartRemoteDataSource.removeFromCart(productId);
    try {
      if (apiResult.isSuccess) {
        return SuccessApiResult(
          data: _cartMapper.toCart(apiResult.getData()!.cart!),
        );
      } else {
        return FailureApiResult(apiResult.getError()!);
      }
    } catch (e) {
      return FailureApiResult(ServerError());
    }
  }

  @override
  Future<ApiResult<Cart>> updateCartQty(String productId, int qty) async {
    var apiResult = await _cartRemoteDataSource.updateCartQty(productId, qty);
    try {
      if (apiResult.isSuccess) {
        return SuccessApiResult(
          data: _cartMapper.toCart(apiResult.getData()!.cart!),
        );
      } else {
        return FailureApiResult(apiResult.getError()!);
      }
    } catch (e) {
      return FailureApiResult(ServerError());
    }
  }
}
