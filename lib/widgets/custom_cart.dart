import 'package:ecommerce_final/models/cart_model.dart';
import 'package:ecommerce_final/providers/cart_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomCart extends StatelessWidget {
  final Cart cart;

  const new({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Card(
      child: ListTile(
        leading: Image.network(cart.image, width: 50, height: 50),
        title: Text(cart.productName),
        subtitle: Text("\$${cart.price}"),
        trailing: Row(
          mainAxisSize: .min,
          children: [
            Container(
              child: Row(
                mainAxisSize: .min,
                children: [
                  IconButton(
                    onPressed: () async {
                      if (cart.quantity > 1) {
                        await provider.updateCart(cart.id, cart.quantity - 1);
                      }
                    },
                    icon: Icon(Icons.remove),
                  ),
                  Text("${cart.quantity}"),
                  IconButton(
                    onPressed: () async {
                      await provider.updateCart(cart.id, cart.quantity + 1);
                    },
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () async {
                await provider.deleteCart(cart.id);
              },
              icon: Icon(Icons.delete),
            ),
          ],
        ),
      ),
    );
  }
}
