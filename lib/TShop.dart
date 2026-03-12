import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import 'package:nikepro/productDetail.dart';
import 'package:nikepro/filters.dart';

class Tshop extends StatefulWidget {
  const Tshop({super.key});

  @override
  State<Tshop> createState() => _TshopState();
}

class _TshopState extends State<Tshop> {
  final Map<String, dynamic> featuredProduct = {
    "image": "assets/images/JT1.png",
    "name": "Tatum 4 PF",
    "type": "Tatum Edition",
    "price": "₹ 11,495",
    "tag": "Featured",
    "description": "The Tatum 4 is a constant evolution, just like your game. A TPU shank underfoot keeps you more stable than ever, while still being the lightest shoe in our lineup. And the construction takes inspiration from athletic shoes to deliver the responsiveness and propulsion you need to stay ahead of the game.",
    "category": "Basketball",
    "additionalImages": "assets/images/JT11.png"
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Featured Product',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildProductCard(
            imagePath: featuredProduct["image"] as String,
            name: featuredProduct["name"] as String,
            type: featuredProduct["type"] as String,
            price: featuredProduct["price"] as String,
            tag: featuredProduct["tag"] as String,
            description: featuredProduct["description"] as String,
            additionalImagePath: featuredProduct["additionalImages"] as String?,
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: FloatingActionButton(
          onPressed: () {
            showSortFilterBottomSheet(context);
          },
          backgroundColor: Colors.white,
          child: const Icon(Icons.tune, color: Colors.black),
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String imagePath,
    required String name,
    required String type,
    required String price,
    required String tag,
    required String description,
    String? additionalImagePath,
  }) {
    final favourites = Provider.of<Favourites>(context);
    final product = {
      "image": imagePath,
      "name": name,
      "type": type,
      "price": price,
    };
    final isFavourite = favourites.isFavourite(product);

    List<String> allImages = [imagePath];
    if (additionalImagePath != null && additionalImagePath.isNotEmpty) {
      allImages.add(additionalImagePath);
    }

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(
              image: imagePath,
              name: name,
              type: type,
              price: price,
              description: description,
              additionalImages: allImages,
              isDarkTheme: false,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 400,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: GestureDetector(
                    onTap: () {
                      favourites.toggleFavourite(product);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFavourite ? Icons.favorite : Icons.favorite_border,
                        color: isFavourite ? Colors.black : Colors.grey,
                        size: 28,
                      ),
                    ),
                  ),
                ),
                if (tag.isNotEmpty)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange[700],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    type,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'MRP : $price',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailPage(
                              image: imagePath,
                              name: name,
                              type: type,
                              price: price,
                              description: description,
                              additionalImages: allImages,
                              isDarkTheme: false,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'View Details',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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