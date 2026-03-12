import 'package:flutter/material.dart';
import 'package:nikepro/favourites.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/productDetail.dart';

import 'filters.dart';

class Upcoming extends StatefulWidget {
  const Upcoming({super.key});

  @override
  State<Upcoming> createState() => _UpcomingState();
}

class _UpcomingState extends State<Upcoming> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'New & Upcoming Drops',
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
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
              indicatorColor: Colors.black,
              indicatorWeight: 3,
              isScrollable: true,
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'Shoes'),
                Tab(text: 'Tops & T-Shirts'),
                Tab(text: 'Shorts'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProductGrid('all'),
                _buildProductGrid('shoes'),
                _buildProductGrid('tops'),
                _buildProductGrid('shorts'),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showSortFilterBottomSheet(context),
        backgroundColor: Colors.white,
        child: const Icon(Icons.tune, color: Colors.black),
      ),
    );
  }

  Widget _buildProductGrid(String category) {
    final allProducts = [
      {
        "image": "assets/images/NU1_converted.png",
        "name": "Nike Vapor 12",
        "type": "Men's Tennis Shoes",
        "price": "₹ 15,197",
        "tag": "Coming Soon",
        "category": "shoes",
        "description": "Engineered for explosive speed and agility on the court, the Nike Vapor 12 combines lightweight construction with responsive cushioning. Its breathable mesh upper and durable rubber outsole provide the perfect balance of comfort and performance for competitive tennis players.",
        "additionalImages": "assets/images/NU11_converted.png"
      },
      {
        "image": "assets/images/JT1.png",
        "name": "Tatum 4 PF",
        "type": "Basketball Shoes",
        "price": "₹ 11,495",
        "tag": "Just In",
        "category": "shoes",
        "description": "Step up your game with the Tatum 4 PF, designed in collaboration with NBA star Jayson Tatum. Featuring responsive Zoom Air cushioning and a supportive upper, these shoes deliver the quick cuts and explosive moves needed to dominate on the hardwood.",
        "additionalImages": "assets/images/JT11.png"
      },
      {
        "image": "assets/images/NU2_converted.png",
        "name": "Nike Structure 26",
        "type": "Running Shoes",
        "price": "₹ 11,895",
        "tag": "Just In",
        "category": "shoes",
        "description": "Built for stability-seeking runners, the Nike Structure 26 offers trusted support mile after mile. Its dual-density midsole provides balanced cushioning while the engineered mesh upper ensures breathability during long runs.",
        "additionalImages": "assets/images/NU22_converted.png"
      },
      {
        "image": "assets/images/NU3_converted.png",
        "name": "Eliud Kipchoge",
        "type": "Men's Dri-FIT Shorts",
        "price": "₹ 3,695",
        "tag": "Coming Soon",
        "category": "shorts",
        "description": "Inspired by marathon legend Eliud Kipchoge, these Dri-FIT running shorts are built for peak performance. Lightweight, moisture-wicking fabric keeps you dry and comfortable whether you're training or racing.",
        "additionalImages": "assets/images/NU33_converted.png"
      },
      {
        "image": "assets/images/NU4_converted.png",
        "name": "Nike Air Zoom",
        "type": "Running Shoes",
        "price": "₹ 10,795",
        "tag": "New",
        "category": "shoes",
        "description": "Experience responsive cushioning with Nike Air Zoom technology. These running shoes feature a springy forefoot unit that returns energy with every stride, perfect for tempo runs and race day performances.",
        "additionalImages": "assets/images/NU44_converted.png"
      },
      {
        "image": "assets/images/NU5_converted.png",
        "name": "Nike Dri-FIT",
        "type": "Training Top",
        "price": "₹ 2,495",
        "tag": "Just In",
        "category": "tops",
        "description": "Stay cool and focused during intense workouts with this Nike Dri-FIT training top. Its sweat-wicking fabric and ergonomic design provide unrestricted movement and comfort for all your training sessions.",
        "additionalImages": "assets/images/NU55_converted.png"
      },
      {
        "image": "assets/images/J4.png",
        "name": "Air Jordan 5 Retro",
        "type": "Men's Shoes",
        "price": "₹ 16,595",
        "tag": "Coming Soon",
        "category": "shoes",
        "description": "A timeless classic returns. The Air Jordan 5 Retro brings back the iconic silhouette that defined a generation. With its distinctive design elements and premium materials, this sneaker seamlessly blends heritage with modern comfort.",
        "additionalImages": "assets/images/J5A.png"
      },
      {
        "image": "assets/images/NU6_converted.png",
        "name": "Nike Flex",
        "type": "Men's Shorts",
        "price": "₹ 2,795",
        "tag": "New",
        "category": "shorts",
        "description": "Move freely in every direction with Nike Flex shorts. The stretchy, lightweight fabric adapts to your body's movements, making these shorts ideal for running, training, or casual wear.",
        "additionalImages": "assets/images/NU66_converted.png"
      },
    ];

    final products = category == "all"
        ? allProducts
        : allProducts.where((p) => p["category"] == category).toList();

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return _buildProductCard(
          imagePath: product["image"]!,
          name: product["name"]!,
          type: product["type"]!,
          price: product["price"]!,
          tag: product["tag"]!,
          description: product["description"] ?? "",
          additionalImages: product["additionalImages"],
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
    String? additionalImages,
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
    if (additionalImages != null && additionalImages.isNotEmpty) {
      additionalImagesList = [additionalImages];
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
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(8),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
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
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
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
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tag,
                      style: TextStyle(
                        color: tag == "Coming Soon"
                            ? Colors.orange[700]
                            : tag == "Just In"
                            ? Colors.red[700]
                            : Colors.green[700],
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      type,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      'MRP : $price',
                      style: const TextStyle(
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