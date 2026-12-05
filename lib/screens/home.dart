import 'package:ecommerce_final/providers/product_provider.dart';
import 'package:ecommerce_final/screens/cart.dart';
import 'package:ecommerce_final/widgets/custom_product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text("Products"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: ((context, value, child) {
          final data = value.productModel?.products;
          if (data == null) {
            value.getproducts();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),

              itemCount: data.length,
              itemBuilder: (context, index) {
                return CustomProduct(product: data[index]);
              },
            );
          }
        }),
      ),
    );
  }
}
