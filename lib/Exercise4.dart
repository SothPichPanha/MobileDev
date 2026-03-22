import 'package:flutter/material.dart';

class Exercise4 extends StatelessWidget {
  const Exercise4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1222),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5B5FEF),
        title: const Text("Shop"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ProductCard(
            name: "Wireless Speaker",
            price: 49.99,
            image:
                "https://cdn-icons-png.flaticon.com/512/1041/1041916.png",
            bgColor: Color(0xFFE8A9A9),
          ),
          SizedBox(height: 16),
          ProductCard(
            name: "Headphones Pro",
            price: 89.99,
            image:
                "https://cdn-icons-png.flaticon.com/512/869/869636.png",
            bgColor: Color(0xFFA9C3E8),
          ),
          SizedBox(height: 16),
          ProductCard(
            name: "Headphones Pro",
            price: 89.99,
            image:
                "https://cdn-icons-png.flaticon.com/512/869/869636.png",
            bgColor: Color(0xFFA9C3E8),
          ),
          SizedBox(height: 16),
          ProductCard(
            name: "Headphones Pro",
            price: 89.99,
            image:
                "https://cdn-icons-png.flaticon.com/512/869/869636.png",
            bgColor: Color(0xFFA9C3E8),
          ),
          SizedBox(height: 16),
          ProductCard(
            name: "Headphones Pro",
            price: 89.99,
            image:
                "https://cdn-icons-png.flaticon.com/512/869/869636.png",
            bgColor: Color(0xFFA9C3E8),
          ),
          SizedBox(height: 16),
          ProductCard(
            name: "Headphones Pro",
            price: 89.99,
            image:
                "https://cdn-icons-png.flaticon.com/512/869/869636.png",
            bgColor: Color(0xFFA9C3E8),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final double price;
  final String image;
  final Color bgColor;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1C1F3A),
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Center(
              child: Image.network(image, height: 60),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      "\$${price.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.greenAccent),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5B5FEF),
                    ),
                    onPressed: () {},
                    child: const Text("Add to Cart"),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}