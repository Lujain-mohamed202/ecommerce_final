class CartModel {
  final List<Cart> cart;

  new({required this.cart});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Cart>(
          (cart) => Cart(
            id: cart["id"],
            productId: cart["productId"] ?? -1,
            productName: cart["productName"] ?? "",
            price: cart["price"],
            quantity: cart["quantity"],
            description: cart["description"] ?? "",
            image: cart["image"] ?? "",
          ),
        )
        .toList();
    return CartModel(cart: templist);
  }
}

class Cart {
  final int id;
  final int productId;
  final String productName;
  final num price;
  final int quantity;
  final String description;
  final String image;

  new({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.description,
    required this.image,
  });
}
