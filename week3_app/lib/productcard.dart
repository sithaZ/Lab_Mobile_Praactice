import 'package:flutter/material.dart';

void main() {
  runApp(const ProductCardApp());
}

class ProductCardApp extends StatelessWidget {
  const ProductCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Product Card Example')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildProductCard(
              image: 'assets/car.png',
              name: 'Car',
              price: '\$100,000',
              description: 'A high-performance sports car with sleek design and powerful engine.',
            ),
            const SizedBox(height: 16),
            _buildProductCard(
              image: 'assets/bike.png',
              name: 'Motorbike',
              price: '\$15,000',
              description: 'A lightweight bike with excellent fuel efficiency and modern design.',
            ),
            const SizedBox(height: 16),
            _buildProductCard(
              image: 'assets/house.png',
              name: 'House',
              price: '\$250,000',
              description: 'A spacious family home with a beautiful garden and modern amenities.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String image,
    required String name,
    required String price,
    required String description,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Product Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                image,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),

            // Name & Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Add to Cart Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Add to Cart'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}