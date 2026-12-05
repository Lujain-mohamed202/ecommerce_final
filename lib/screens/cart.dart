import 'package:ecommerce_final/providers/cart_provider.dart';
import 'package:ecommerce_final/widgets/custom_cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.pink, title: Text("Cart")),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final data = value.cartModel?.cart;
          if (data == null) {
            value.getcart();
            return Center(child: CircularProgressIndicator());
          } else {
            return Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: ((context, index) {
                  return CustomCart(cart: data[index]);
                }),
              ),
            );
          }
        },
      ),
    );
  }
}
