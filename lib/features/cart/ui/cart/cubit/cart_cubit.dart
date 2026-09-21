import 'package:ecommerce_c19/features/cart/domain/repository/cart_repository.dart';
import 'package:ecommerce_c19/features/cart/ui/cart/cubit/cart_state.dart';
import 'package:ecommerce_c19/features/common/utils/resource.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';

@singleton
class CartCubit extends Cubit<CartState> {
  final CartRepository _cartRepository;

  CartCubit(this._cartRepository) : super(CartState.initial());

  void getCart() async {
    emit(state.copyWith(cartApi: Resource.loading(data: state.cartApi.data)));
    var apiResult = await _cartRepository.getCart();
    if (apiResult.isSuccess) {
      emit(
        state.copyWith(cartApi: Resource.success(data: apiResult.getData()!)),
      );
    } else {
      showErrorToast(apiResult.errorMessage);
      emit(
        state.copyWith(
          cartApi: Resource.error(
            errorMessage: apiResult.errorMessage,
            data: state.cartApi.data,
          ),
        ),
      );
    }
  }

  void addToCart(String productId) async {
    var productIds = state.productIds;
    productIds.add(productId);
    emit(
      state.copyWith(
        cartApi: Resource.loading(data: state.cartApi.data),
        productIds: productIds,
      ),
    );
    var apiResult = await _cartRepository.addToCart(productId);
    var newerProductIds = state.productIds;
    newerProductIds.remove(productId);
    if (apiResult.isSuccess) {
      emit(
        state.copyWith(
          cartApi: Resource.success(data: apiResult.getData()!),
          productIds: newerProductIds,
        ),
      );
    } else {
      showErrorToast(apiResult.errorMessage);
      emit(
        state.copyWith(
          cartApi: Resource.error(
            errorMessage: apiResult.errorMessage,
            data: state.cartApi.data,
          ),
          productIds: newerProductIds,
        ),
      );
    }
  }

  void removeFromCart(String productId) async {
    var productIds = state.productIds;
    productIds.add(productId);
    emit(
      state.copyWith(
        cartApi: Resource.loading(data: state.cartApi.data),
        productIds: productIds,
      ),
    );
    var apiResult = await _cartRepository.removeFromCart(productId);
    var newerProductIds = state.productIds;
    newerProductIds.remove(productId);
    if (apiResult.isSuccess) {
      emit(
        state.copyWith(
          cartApi: Resource.success(data: apiResult.getData()!),
          productIds: newerProductIds,
        ),
      );
    } else {
      showErrorToast(apiResult.errorMessage);
      emit(
        state.copyWith(
          cartApi: Resource.error(
            errorMessage: apiResult.errorMessage,
            data: state.cartApi.data,
          ),
          productIds: newerProductIds,
        ),
      );
    }
  }

  void updateCartQty(String productId, int qty) async {
    var productIds = state.productIds;
    productIds.add(productId);
    emit(
      state.copyWith(
        cartApi: Resource.loading(data: state.cartApi.data),
        productIds: productIds,
      ),
    );

    var apiResult = await _cartRepository.updateCartQty(productId, qty);
    var newerProductIds = state.productIds;
    newerProductIds.remove(productId);
    if (apiResult.isSuccess) {
      emit(
        state.copyWith(
          cartApi: Resource.success(data: apiResult.getData()!),
          productIds: newerProductIds,
        ),
      );
    } else {
      print("state.cartApi.data = ${state.cartApi.data}");
      showErrorToast(apiResult.errorMessage);
      emit(
        state.copyWith(
          cartApi: Resource.error(
            errorMessage: apiResult.errorMessage,
            data: state.cartApi.data,
          ),
          productIds: newerProductIds,
        ),
      );
    }
  }
}
void showErrorToast(String message){
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0
  );
}
