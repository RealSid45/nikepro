import 'package:flutter/material.dart';
import 'package:nikepro/favourites.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/productDetail.dart';

class Viewmore1 extends StatefulWidget {
  Viewmore1({super.key});

  @override
  State<Viewmore1> createState() => _Viewmore1State();
}

class _Viewmore1State extends State<Viewmore1> {
  final scaffoldkey = GlobalKey<ScaffoldState>();

  final List<Map<String, dynamic>> products = [
    {
      "image": "assets/images/N1.png",
      "name": "Nike Air Force 1 '07",
      "type": "Men's Shoes",
      "price": "₹ 10,500",
      "description": "Comfortable, durable and timeless—it's number one for a reason. The classic '80s construction is paired with premium materials for style that lasts both on court or on the go.",
      "additionalImages": ["assets/images/N11.png"],
    },
    {
      "image": "assets/images/N2.png",
      "name": "Nike Dunk Low Retro",
      "type": "Men's Shoes",
      "price": "₹ 8,295",
      "description": "Created for the hardwood but taken to the streets, this '80s basketball icon returns with classic details and throwback hoops flair.",
      "additionalImages": ["assets/images/N22.png"],
    },
    {
      "image": "assets/images/N3.png",
      "name": "Nike White Blazer Mid",
      "type": "Men's Shoes",
      "price": "₹ 7,195",
      "description": "The Nike Blazer Mid brings a classic look inspired by '70s basketball to the streets with a suede upper and vintage style.",
      "additionalImages": ["assets/images/N33.png"],
    },
    {
      "image": "assets/images/N4.png",
      "name": "Nike Air Max 90",
      "type": "Men's Shoes",
      "price": "₹ 9,995",
      "description": "Nothing as fly, nothing as comfortable, nothing as proven. The Air Max 90 stays true to its OG running roots with the iconic Waffle sole and stitched overlays.",
      "additionalImages": ["assets/images/N44.png"],
    },
    {
      "image": "assets/images/N5.png",
      "name": "Nike Air Max 1",
      "type": "Men's Shoes",
      "price": "₹ 15,760",
      "description": "Meet the leader of the pack. Walking on Air changed the game, and the Air Max 1 continues to revolutionize sneaker culture with classic details and innovative cushioning.",
      "additionalImages": ["assets/images/N55.png"],
    },
    {
      "image": "assets/images/N6.png",
      "name": "Nike Cortez Basic",
      "type": "Men's Shoes",
      "price": "₹ 9,995",
      "description": "The Nike Cortez brings retro running style to your daily rotation. A lightweight foam midsole teams up with the iconic herringbone-patterned outsole for comfortable traction.",
      "additionalImages": ["assets/images/N66.png"],
    },
    {
      "image": "assets/images/N7.png",
      "name": "Nike Vaporfly 3",
      "type": "Running Shoes",
      "price": "₹ 20,695",
      "description": "Designed for racing and fast training, the Nike Vaporfly 3 features responsive cushioning and a carbon fiber plate for maximum energy return.",
      "additionalImages": ["assets/images/N77.png"],
    },
    {
      "image": "assets/images/N8.png",
      "name": "Nike Winflo 11",
      "type": "Running Shoes",
      "price": "₹ 8,695",
      "description": "Soft, smooth, and supportive, the Nike Winflo 11 is designed for comfort on your daily runs with responsive cushioning and a breathable upper.",
      "additionalImages": ["assets/images/N88.png"],
    },
    {
      "image": "assets/images/N9.png",
      "name": "Nike Air Nova X",
      "type": "Kid's Shoes",
      "price": "₹ 5,995",
      "description": "Comfortable and stylish, the Nike Air Nova X keeps little feet happy with cushioned support and fun, bold colors.",
      "additionalImages": ["assets/images/N99.png"],
    },
    {
      "image": "assets/images/N10.png",
      "name": "Nike Flex Experience",
      "type": "Running Shoes",
      "price": "₹ 4,995",
      "description": "Flexible, lightweight, and comfortable, the Nike Flex Experience is perfect for everyday training and casual wear.",
      "additionalImages": ["assets/images/N1010.png"],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Top picks for you",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return _ProductCard1(
              image: product["image"]!,
              name: product["name"]!,
              type: product["type"]!,
              price: product["price"]!,
              description: product["description"]!,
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
                      isDarkTheme: false,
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

class _ProductCard1 extends StatelessWidget {
  final String image;
  final String name;
  final String type;
  final String price;
  final String description;
  final VoidCallback onTap;

  _ProductCard1({
    required this.image,
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final favourites = Provider.of<Favourites>(context);
    final product = {"image": image, "name": name, "type": type, "price": price};
    final isFavourite = favourites.isFavourite(product);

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
              offset: Offset(2, 4),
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
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(12)),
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
                      onTap: () {
                        favourites.toggleFavourite(product);
                      },
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Icon(
                          isFavourite ? Icons.favorite : Icons.favorite_border,
                          color: isFavourite ? Colors.red : Colors.grey,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2),
                  Text(
                    type,
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "MRP: $price",
                    style: TextStyle(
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