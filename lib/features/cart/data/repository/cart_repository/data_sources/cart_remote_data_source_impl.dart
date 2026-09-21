import 'package:ecommerce_c19/features/cart/data/repository/cart_repository/data_sources/cart_remote_data_source.dart';
import 'package:ecommerce_c19/features/network/api/api_services.dart';
import 'package:ecommerce_c19/features/network/api_result.dart';
import 'package:ecommerce_c19/features/network/model/request/cart/add_product_to_cart_request.dart';
import 'package:ecommerce_c19/features/network/model/request/cart/update_product_qty_request.dart';
import 'package:ecommerce_c19/features/network/model/response/cart/cart_response.dart';
import 'package:ecommerce_c19/features/network/utils/handle_dio_error.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CartRemoteDataSource)
class CartRemoteDataSourceImpl extends CartRemoteDataSource {
  final ApiServices _apiServices;

  CartRemoteDataSourceImpl(this._apiServices);

  @override
  Future<ApiResult<CartResponse>> addToCart(String productId) async {
    try {
      await _apiServices.addProductToCart(AddProductToCartRequest(productId: productId),);
      print("20- CartRemoteDataSourceImpl addToCart  addToCart");
      return await getCart();
    } catch (e) {
      print("21- CartRemoteDataSourceImpl addToCart  $e");
      return handleApiErrors(e);
    }
  }

  @override
  Future<ApiResult<CartResponse>> getCart() async {
    try {
      CartResponse cartResponse = await _apiServices.getCart();
      return SuccessApiResult(data: cartResponse);
    } catch (e) {
      return handleApiErrors(e);
    }
  }

  @override
  Future<ApiResult<CartResponse>> removeFromCart(String productId) async {
    try {
      CartResponse cartResponse = await _apiServices.deleteProductFromCart(
        productId,
      );
      return SuccessApiResult(data: cartResponse);
    } catch (e) {
      return handleApiErrors(e);
    }
  }

  @override
  Future<ApiResult<CartResponse>> updateCartQty(
    String productId,
    int qty,
  ) async {
    try {
      CartResponse cartResponse = await _apiServices.updateProductQty(
        productId,
        UpdateProductQtyRequest(count: qty.toString()),
      );
      return SuccessApiResult(data: cartResponse);
    } catch (e) {
      return handleApiErrors(e);
    }
  }
}
