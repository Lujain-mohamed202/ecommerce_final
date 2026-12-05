import 'package:ecommerce_final/models/cart_model.dart';
import 'package:ecommerce_final/services/cart_service.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;

  Future<void> getcart() async {
    cartModel = await CartService.getcart();
    notifyListeners();
  }

  Future<void> addToCart(int productId, int quantity) async {
    await CartService.addToCart(productId, quantity);
    await getcart();
  }

  Future<void> updateCart(int cartId, int quantity) async {
    await CartService.updateCart(cartId, quantity);
    await getcart();
  }

  Future<void> deleteCart(int cartId) async {
    await CartService.deleteCart(cartId);
    await getcart();
  }
}
