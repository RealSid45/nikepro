import 'package:flutter/material.dart';
import 'package:nikepro/favourites.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/productDetail.dart';

class Viewmore2 extends StatelessWidget {
  Viewmore2({super.key});

  final List<Map<String, dynamic>> products = [
    {
      "image": "assets/images/J1.png",
      "name": "Air Jordan 1",
      "type": "Men's Shoes",
      "price": "₹ 16,995",
      "description": "The Air Jordan 1 is a legend reimagined. This iconic silhouette brings together classic design elements with premium materials for a timeless look that never goes out of style.",
      "additionalImages": ["assets/images/J1A.png"],
    },
    {
      "image": "assets/images/J2.png",
      "name": "Air Jordan 4",
      "type": "Men's Shoes",
      "price": "₹ 19,495",
      "description": "The Air Jordan 4 revolutionized sneaker design with its unique mesh panels, visible Air cushioning, and iconic wing eyelets. A true classic reimagined for today.",
      "additionalImages": ["assets/images/J4A.png"],
    },
    {
      "image": "assets/images/J11.png",
      "name": "Air Jordan 11",
      "type": "Men's Shoes",
      "price": "₹ 20,295",
      "description": "The Air Jordan 11 changed the game with its patent leather mudguard and full-length Air cushioning. Experience the shoe that redefined basketball footwear.",
      "additionalImages": ["assets/images/J11A.png"],
    },
    {
      "image": "assets/images/J6.png",
      "name": "Air Jordan 6",
      "type": "Men's Shoes",
      "price": "₹ 18,395",
      "description": "The Air Jordan 6 brought Michael Jordan his first championship. With its distinctive spoiler design and premium construction, it remains an icon of basketball culture.",
      "additionalImages": ["assets/images/J6A.png"],
    },
    {
      "image": "assets/images/J4.png",
      "name": "Air Jordan 5",
      "type": "Men's Shoes",
      "price": "₹ 16,595",
      "description": "Inspired by WWII fighter planes, the Air Jordan 5 features reflective tongue, fighter plane-inspired design elements, and visible Air cushioning for ultimate performance.",
      "additionalImages": ["assets/images/J5A.png"],
    },
    {
      "image": "assets/images/J3.png",
      "name": "Air Jordan 3",
      "type": "Men's Shoes",
      "price": "₹ 15,995",
      "description": "The Air Jordan 3 introduced the iconic elephant print and visible Air cushioning to the world. Designed by Tinker Hatfield, it's a masterpiece of sneaker design.",
      "additionalImages": ["assets/images/J3A.png"],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final favourites = Provider.of<Favourites>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Jordan must-haves for you",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return _ProductCard2(
              image: product["image"]!,
              name: product["name"]!,
              type: product["type"]!,
              price: product["price"]!,
              description: product["description"]!,
              onFavouriteToggle: () {
                favourites.toggleFavourite({
                  "image": product["image"]!,
                  "name": product["name"]!,
                  "type": product["type"]!,
                  "price": product["price"]!,
                });
              },
              isFavourite: favourites.isFavourite({
                "image": product["image"]!,
                "name": product["name"]!,
                "type": product["type"]!,
                "price": product["price"]!,
              }),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailPage(
                      image: product["image"]!,
                      name: product["name"]!,
                      type: product["type"]!,
                      price: product["price"]!,
                      description: product["description"]!,
                      additionalImages: List<String>.from(product["additionalImages"] ?? [product["image"]!]),
                      isDarkTheme: true,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _ProductCard2 extends StatelessWidget {
  final String image;
  final String name;
  final String type;
  final String price;
  final String description;
  final bool isFavourite;
  final VoidCallback onFavouriteToggle;
  final VoidCallback onTap;

  const _ProductCard2({
    required this.image,
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.isFavourite,
    required this.onFavouriteToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12)),
                      image: DecorationImage(
                        image: AssetImage(image),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: onFavouriteToggle,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Icon(
                          isFavourite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavourite ? Colors.black : Colors.grey,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    type,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "MRP: $price",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}