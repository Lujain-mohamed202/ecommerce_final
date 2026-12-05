import 'package:ecommerce_final/models/product_model.dart';
import 'package:ecommerce_final/services/product_service.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;

  Future<void> getproducts() async {
    productModel = await ProductService.getproducts();
    notifyListeners();
  }
}
