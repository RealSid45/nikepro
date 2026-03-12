import 'package:flutter/material.dart';
import 'package:nikepro/favourites.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/productDetail.dart';

import 'filters.dart';


class Sneakers extends StatefulWidget {
  Sneakers({super.key});

  @override
  State<Sneakers> createState() => _SneakersState();
}

class _SneakersState extends State<Sneakers> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> allProducts = [
    {
      "image": "assets/images/NSneak1.png",
      "name": "Nike Air Max Dn Roam",
      "type": "Men's Shoes",
      "price": "₹ 16,995",
      "tag": "Just In",
      "description": "Turn heads with the Nike Air Max Dn Roam, designed for comfort that feels as bold as it looks. Dual Air units in the heel deliver responsive bounce, while its sleek, sculpted upper adds a futuristic touch. Perfect for those who want performance tech wrapped in street-style flair.",
      "category": "Shoes",
      "additionalImages": "assets/images/NSneak11.png"
    },
    {
      "image": "assets/images/NSneak2.png",
      "name": "Nike Air Max Pulse",
      "type": "Men's Shoes",
      "price": "₹ 13,995",
      "tag": "",
      "description": "The Air Max Pulse reimagines classic Nike Air comfort with a modern, urban edge. Its soft mesh upper and durable Air cushioning make it ideal for long days on the move, while clean design lines and tonal colorways keep your look effortlessly sharp and versatile.",
      "category": "Shoes",
      "additionalImages": "assets/images/NSneak22.png"
    },
    {
      "image": "assets/images/NSneak3.png",
      "name": "Nike Shox TL",
      "type": "Women's Shoes",
      "price": "₹ 15,995",
      "tag": "Just In",
      "description": "A bold revival of early-2000s energy, the Nike Shox TL turns nostalgia into statement style. With its signature Shox columns delivering springy comfort and a dynamic, mesh-layered build, this pair brings futuristic cushioning to your daily rotation — stylish and powerful with every step.",
      "category": "Shoes",
      "additionalImages": "assets/images/NSneak33.png"
    },
    {
      "image": "assets/images/NSneak4.png",
      "name": "Jordan NOLA Slide",
      "type": "Women's Slide",
      "price": "₹ 3,195",
      "tag": "Just In",
      "description": "Slip into ease with the Jordan NOLA Slide — a perfect mix of comfort and cool. Featuring a cushioned foam sole, smooth strap, and iconic Jumpman branding, it's built for everyday wear, from lounging indoors to laid-back days out in the city.",
      "category": "Slides",
      "additionalImages": "assets/images/NSneak44.png"
    },
    {
      "image": "assets/images/NSneak5.png",
      "name": "Nike Air Force 1 Low",
      "type": "Men's Shoes",
      "price": "₹ 10,795",
      "tag": "",
      "description": "An undisputed legend of street fashion, the Nike Air Force 1 Low blends classic design with modern comfort. With premium leather, soft Air cushioning, and a durable rubber outsole, it's a timeless essential that brings effortless confidence to any outfit.",
      "category": "Shoes",
      "additionalImages": "assets/images/NSneak55.png"
    },
    {
      "image": "assets/images/NSneak6.png",
      "name": "Nike Dunk Low",
      "type": "Unisex Shoes",
      "price": "₹ 8,695",
      "tag": "New",
      "description": "The Nike Dunk Low bridges basketball heritage and streetwear flair. Featuring a premium leather upper, padded ankle collar, and classic two-tone design, it's a statement of individuality and everyday comfort — a sneaker that never goes out of trend.",
      "category": "Shoes",
      "additionalImages": "assets/images/NSneak66.png"
    },
  ];

  List<Map<String, dynamic>> get shoesOnly {
    return allProducts.where((product) => product["category"] == "Shoes").toList();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Sneakers of the Week',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
              indicatorColor: Colors.black,
              indicatorWeight: 3,
              tabs: [
                Tab(text: 'All'),
                Tab(text: 'Shoes'),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProductGrid(allProducts),
                _buildProductGrid(shoesOnly),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: FloatingActionButton(
          onPressed: () {
            showSortFilterBottomSheet(context);
          },
          backgroundColor: Colors.white,
          child: Icon(Icons.tune, color: Colors.black),
        ),
      ),
    );
  }

  Widget _buildProductGrid(List<Map<String, dynamic>> products) {
    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];

        dynamic additionalImagesRaw = product["additionalImages"] ?? product["additional image"];
        String? additionalImagePath;

        if (additionalImagesRaw is String) {
          additionalImagePath = additionalImagesRaw;
        } else if (additionalImagesRaw is List && additionalImagesRaw.isNotEmpty) {
          additionalImagePath = additionalImagesRaw[0].toString();
        }

        return _buildProductCard(
          imagePath: product["image"] as String,
          name: product["name"] as String,
          type: product["type"] as String,
          price: product["price"] as String,
          tag: product["tag"] as String,
          description: product["description"] as String,
          additionalImagePath: additionalImagePath,
        );
      },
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

    List<String>? additionalImagesList;
    if (additionalImagePath != null && additionalImagePath.isNotEmpty) {
      additionalImagesList = [additionalImagePath];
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
              additionalImages: additionalImagesList,
              isDarkTheme: false,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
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
            Stack(
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(8),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(8),
                    ),
                    child: Image.asset(
                      imagePath,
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
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFavourite ? Icons.favorite : Icons.favorite_border,
                        color: isFavourite ? Colors.black : Colors.grey,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (tag.isNotEmpty)
                      Text(
                        tag,
                        style: TextStyle(
                          color: Colors.orange[700],
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    if (tag.isNotEmpty) SizedBox(height: 4),
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Text(
                      type,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Spacer(),
                    Text(
                      'MRP : $price',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}