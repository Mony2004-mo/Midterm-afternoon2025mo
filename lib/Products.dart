import 'package:flutter/material.dart';
import 'package:midterm_mo/Home.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {'name': 'Laptop', 'price': '\$1200', 'icon': Icons.computer},
      {'name': 'Headphones', 'price': '\$100', 'icon': Icons.headphones},
      {'name': 'Smartphone', 'price': '\$800', 'icon': Icons.phone_android},
      {'name': 'Camera', 'price': '\$500', 'icon': Icons.camera_alt},
      {'name': 'Watch', 'price': '\$250', 'icon': Icons.watch},
      {'name': 'Keyboard', 'price': '\$80', 'icon': Icons.keyboard},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products 💚'),
        backgroundColor: Colors.green,
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              color: Colors.green.shade50,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.green.shade100,
                    radius: 30,
                    child: Icon(
                      product['icon'] as IconData,
                      size: 30,
                      color: Colors.green.shade800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    product['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    product['price'],
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
