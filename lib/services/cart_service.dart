import 'package:dio/dio.dart';
import 'package:ecommerce_final/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();

  static Future<CartModel> getcart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return CartModel.fromJson(response.data);
  }

  static Future<void> addToCart(int productId, int quantity) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    await dio.post(
      "https://e-shoppingapi.runasp.net/api/Cart",
      data: {"productId": productId, "quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  static Future<void> updateCart(int cartId, int quantity) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    await dio.put(
      "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
      data: {"quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  static Future<void> deleteCart(int cartid) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    await dio.delete(
      "https://e-shoppingapi.runasp.net/api/Cart/$cartid",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }
}
