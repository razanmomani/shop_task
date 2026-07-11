class CartItem {
  const CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.quantity,
  });

  final int id;
  final String title;
  final double price;
  final String image;
  final int quantity;

  double get subtotal => price * quantity;
}
