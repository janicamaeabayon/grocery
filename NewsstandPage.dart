import 'package:flutter/material.dart';

class Newsstandpage extends StatelessWidget {
  const Newsstandpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "New Arrivals 👟",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildShoeCard(
            "Nike Air Max 270",
            "Comfort meets style in this classic running shoe.",
            "https://static.nike.com/a/images/t_prod_ss/w_960,c_limit,f_auto/13df3a11-94dc-4ac2-a3df-4dfb0f1cfb22/air-max-270-shoes-5n84R1.png",
            "\$180",
          ),
          _buildShoeCard(
            "Adidas Ultraboost",
            "Responsive cushioning for all-day performance.",
            "https://assets.adidas.com/images/w_600,f_auto,q_auto/3f7b3decbad048b2b70ea9d6012e6b60_9366/Ultraboost_Light_Shoes_Black_ID9687_01_standard.jpg",
            "\$200",
          ),
          _buildShoeCard(
            "Puma RS-X",
            "Retro-inspired sneakers built for comfort and energy.",
            "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa/global/390775/02/sv01/fnd/PNA/fmt/png",
            "\$150",
          ),
        ],
      ),
    );
  }

  Widget _buildShoeCard(
    String name,
    String desc,
    String imageUrl,
    String price,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(imageUrl, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(desc, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
