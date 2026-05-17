import 'package:flutter/material.dart';
import 'package:flutter_shoe_store/models/shoe_model.dart';

class CartItemWidget extends StatelessWidget {
  final Shoe shoe;
  final int quantity;
  final VoidCallback onDelete;

  const CartItemWidget({
    super.key,
    required this.shoe,
    required this.quantity,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(shoe.image, width: 60, fit: BoxFit.cover),
        title: Text(
          shoe.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Giá: ${shoe.price} \$',
          style: const TextStyle(color: Colors.blue),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Số lượng: $quantity',
              style: const TextStyle(color: Colors.blue),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
