import 'package:flutter/material.dart';
import 'package:flutter_shoe_store/models/cart_item_widget.dart';
import 'package:flutter_shoe_store/models/shoe_item_widget.dart';
import 'package:flutter_shoe_store/models/shoe_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shoe Store',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Shoe> _shoes = [
    Shoe(
      name: 'Nike Air Max',
      price: 120.0,
      image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=200',
    ),
    Shoe(
      name: 'Adidas Ultraboost',
      price: 150.0,
      image:
          'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=200',
    ),
    Shoe(
      name: 'Puma RS-X',
      price: 100.0,
      image:
          'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=200',
    ),
    Shoe(
      name: 'Nike Air Max 2',
      price: 120.0,
      image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=200',
    ),
  ];

  final Map<String, int> _cart = {};

  void _addToCart(Shoe shoe) {
    setState(() {
      if (_cart.containsKey(shoe.name)) {
        _cart[shoe.name] = _cart[shoe.name]! + 1;
      } else {
        _cart[shoe.name] = 1;
      }
    });
  }

  void _removeFromCart(String name) {
    setState(() {
      _cart.remove(name);
    });
  }

  double get _totalPrice {
    double total = 0;
    _cart.forEach((name, qty) {
      final shoe = _shoes.firstWhere((s) => s.name == name);
      total += shoe.price * qty;
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shoe Store'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Giỏ hàng
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Giỏ hàng',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 380,
            child: _cart.isEmpty
                ? const Center(
                    child: Text(
                      'Giỏ hàng trống',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView(
                    children: _cart.entries.map((entry) {
                      final shoe = _shoes.firstWhere(
                        (s) => s.name == entry.key,
                      );
                      return CartItemWidget(
                        shoe: shoe,
                        quantity: entry.value,
                        onDelete: () => _removeFromCart(entry.key),
                      );
                    }).toList(),
                  ),
          ),

          // Tổng tiền
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tổng tiền:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${_totalPrice.toStringAsFixed(2)} \$',
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Danh sách giày
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Danh sách giày',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: _shoes.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 160,
                  child: ShoeItemWidget(
                    shoe: _shoes[index],
                    onAdd: () => _addToCart(_shoes[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
