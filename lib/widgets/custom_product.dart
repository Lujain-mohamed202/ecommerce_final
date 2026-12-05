import 'package:ecommerce_final/models/product_model.dart';
import 'package:ecommerce_final/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomProduct extends StatelessWidget {
  final Product product;

  const new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        spacing: 10,
        children: [
          Image.network(
            product.image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 60,
          ),
          Text(
            product.name,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          Text(
            product.description,
            style: TextStyle(color: const Color.fromARGB(255, 92, 92, 92)),
          ),
          SizedBox(height: 70),
          Row(
            children: [
              Text("\$${product.price}"),
              Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () async {
                  await provider.addToCart(product.id, 1);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("product added successfully")),
                  );
                },
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    Icon(Icons.shopping_cart_checkout_rounded),
                    Text("Add"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
