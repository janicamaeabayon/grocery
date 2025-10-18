import 'package:flutter/material.dart';
import 'package:flutter_application_1/Basket.dart';
import '/app_drawer.dart';
import '/Cart_manager.dart';

class Shop extends StatefulWidget {
  const Shop({super.key});

  @override
  State<Shop> createState() => _ShopState();
}

class _ShopState extends State<Shop> {
  final List<Map<String, dynamic>> hoodies = [
    {
      "name": "Nike Structure 26",
      "price": 145,
      "image":
          "https://static.nike.com/a/images/t_web_pw_592_v2/f_auto/6c88d017-2a5e-44fb-9c4e-a4175dada788/W+NIKE+STRUCTURE+26.png",
    },
    {
      "name": "Nike Alphafly 3",
      "price": 295,
      "image":
          "https://static.nike.com/a/images/t_web_pdp_535_v2/f_auto/e0ee1daf-39f3-4151-a1a2-bb4192d7975f/W+AIR+ZOOM+ALPHAFLY+NEXT%25+3.png",
    },
    {
      "name": "Nike Pegasus Trail 5",
      "price": 124,
      "image":
          "https://static.nike.com/a/images/t_web_pdp_535_v2/f_auto/5f6841d2-9553-4208-b090-c205435cbc4e/W+NIKE+REACTX+PEGASUS+TRAIL+5.png",
    },
    {
      "name": "Nike Vomero Premium",
      "price": 230,
      "image":
          "https://static.nike.com/a/images/t_web_pdp_535_v2/f_auto/0f92bdc6-f4f0-4954-a437-04ae2422029b/W+NIKE+VOMERO+PREMIUM.png",
    },
    {
      "name": "Nike Pegasus Premium",
      "price": 230,
      "image":
          "https://static.nike.com/a/images/t_web_pdp_535_v2/f_auto/296d9cd4-0265-41a8-8ad8-22013014a4d5/W+NIKE+PEGASUS+PREMIUM.png",
    },
    {
      "name": "Nike Revolution 8",
      "price": 75,
      "image":
          "https://static.nike.com/a/images/t_web_pdp_535_v2/f_auto/5a53086b-2aa7-4efb-b37b-30339e8ca791/W+NIKE+REVOLUTION+8.png",
    },
    {
      "name": "Nike Pegasus Premium SE",
      "price": 220,
      "image":
          "https://static.nike.com/a/images/t_web_pdp_535_v2/f_auto/92842d2d-7ed2-423e-9e9c-bb8edc592a87/W+NIKE+PEGASUS+PREMIUM+SE.png",
    },
    {
      "name": "Purple Dream Hoodie",
      "price": 43.80,
      "image":
          "https://imgs.search.brave.com/HpQZJMV0W1CxbUPAPSwix3VrdW3jPew6Fl1_xQJVvbw/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLmV0/c3lzdGF0aWMuY29t/LzI2MTU0MTkzL2Mv/NjM4LzYzOC8xLzAv/aWwvMzZjMzg0LzM4/Nzg3MDMyOTgvaWxf/MzAweDMwMC4zODc4/NzAzMjk4Xzg0MmEu/anBn",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shoes Shop'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BasketPage()),
              );
            },
            icon: const Icon(Icons.add_shopping_cart),
          ),
        ],
      ),
      drawer: AppDrawer(),
      body: ListView.builder(
        itemCount: hoodies.length,
        itemBuilder: (context, index) {
          final hoodie = hoodies[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(
                hoodie['image'],
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(hoodie['name']),
              subtitle: Text("\$${hoodie['price']}"),
              trailing: IconButton(
                icon: const Icon(Icons.add_shopping_cart, color: Colors.green),
                onPressed: () {
                  CartManager.instance.addToCart(hoodie);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${hoodie["name"]} added to basket'),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
