import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import 'package:nikepro/productDetail.dart';
import 'filters.dart';

class Bestsellers extends StatefulWidget {
  const Bestsellers({Key? key}) : super(key: key);

  @override
  State<Bestsellers> createState() => _BestsellersState();
}

class _BestsellersState extends State<Bestsellers> with SingleTickerProviderStateMixin {
  late TabController _tabController;


  final List<Map<String, dynamic>> allProducts = [
    {
      "image": "assets/images/N1.png",
      "name": "Nike Air Force 1 '07",
      "type": "Men's Shoes",
      "price": "₹ 10,500",
      "tag": "Bestseller",
      "description": "Comfortable, durable and timeless—it's number one for a reason. The classic '80s construction is paired with premium materials for style that lasts.",
      "category": "Shoes",
      "additionalImages": ["assets/images/N11.png"],
    },
    {
      "image": "assets/images/N2.png",
      "name": "Nike Dunk Low Retro",
      "type": "Men's Shoes",
      "price": "₹ 8,295",
      "tag": "Bestseller",
      "description": "Created for the hardwood but taken to the streets, this '80s basketball icon returns with classic details and throwback hoops flair.",
      "category": "Shoes",
      "additionalImages": ["assets/images/N22.png"],
    },
    {
      "image": "assets/images/N4.png",
      "name": "Nike Air Max 90",
      "type": "Men's Shoes",
      "price": "₹ 9,995",
      "tag": "Bestseller",
      "description": "Nothing as fly, nothing as comfortable, nothing as proven. The Air Max 90 stays true to its OG running roots with the iconic Waffle sole.",
      "category": "Shoes",
      "additionalImages": ["assets/images/N44.png"],
    },
    {
      "image": "assets/images/N3.png",
      "name": "Nike Blazer Mid '77",
      "type": "Men's Shoes",
      "price": "₹ 7,195",
      "tag": "Bestseller",
      "description": "The Nike Blazer Mid brings a classic look inspired by '70s basketball to the streets with a suede upper and vintage style.",
      "category": "Shoes",
      "additionalImages": ["assets/images/N33.png"],
    },
    {
      "image": "assets/images/N5.png",
      "name": "Nike Air Max 1",
      "type": "Men's Shoes",
      "price": "₹ 15,760",
      "tag": "Bestseller",
      "description": "Meet the leader of the pack. Walking on Air changed the game, and the Air Max 1 continues to revolutionize sneaker culture.",
      "category": "Shoes",
      "additionalImages": ["assets/images/N55.png"],
    },
    {
      "image": "assets/images/N6.png",
      "name": "Nike Cortez",
      "type": "Unisex Shoes",
      "price": "₹ 9,995",
      "tag": "Bestseller",
      "description": "The Nike Cortez brings retro running style to your daily rotation with its classic look and comfortable fit.",
      "category": "Shoes",
      "additionalImages": ["assets/images/N66.png"],
    },
    {
      "image": "assets/images/NL3.png",
      "name": "Nike Sportswear Tech Fleece",
      "type": "Men's Hoodie",
      "price": "₹ 6,995",
      "tag": "Bestseller",
      "description": "Premium, lightweight fleece provides warmth without the weight. A Nike icon for everyday comfort.",
      "category": "Apparel",
      "additionalImages": ["assets/images/NL33.png"],
    },
    {
      "image": "assets/images/NL4.png",
      "name": "Nike Club Fleece",
      "type": "Men's Pullover Hoodie",
      "price": "₹ 3,495",
      "tag": "Bestseller",
      "description": "A dependable hoodie that brings together comfort and signature Nike styling with mid-weight fleece.",
      "category": "Apparel",
      "additionalImages": ["assets/images/NL44.png"],
    },
    {
      "image": "assets/images/NL1.png",
      "name": "Nike Court Vision Low",
      "type": "Men's Shoes",
      "price": "₹ 4,995",
      "tag": "Bestseller",
      "description": "A classic basketball-inspired silhouette reimagined for everyday wear with sustainable materials.",
      "category": "Shoes",
      "additionalImages": ["assets/images/NL11.png"],
    },
    {
      "image": "assets/images/NL2.png",
      "name": "Nike Sportswear Tee",
      "type": "Men's T-Shirt",
      "price": "₹ 1,295",
      "tag": "Bestseller",
      "description": "A soft cotton-blend tee featuring bold graphic branding across the chest—an easy go-to for your casual wardrobe.",
      "category": "Apparel",
      "additionalImages": ["assets/images/NL22.png"],
    },
    {
      "image": "assets/images/NR1.png",
      "name": "Nike Alphafly 3",
      "type": "Premium Running Shoes",
      "price": "₹ 22,795",
      "tag": "Bestseller",
      "description": "Step into elite performance with the Alphafly 3 — the lightest ever in its line with carbon-fibre plate technology.",
      "category": "Shoes",
      "additionalImages": ["assets/images/NR11.png"],
    },
    {
      "image": "assets/images/NR2.png",
      "name": "Nike Zoom Fly 6",
      "type": "Men's Running Shoes",
      "price": "₹ 16,147",
      "tag": "Bestseller",
      "description": "The Zoom Fly 6 is tuned for everyday training and speed sessions with responsive ZoomX foam midsole.",
      "category": "Shoes",
      "additionalImages": ["assets/images/NR22.png"],
    },
  ];

  List<Map<String, dynamic>> get shoesOnly {
    return allProducts.where((product) => product["category"] == "Shoes").toList();
  }

  List<Map<String, dynamic>> get apparelOnly {
    return allProducts.where((product) => product["category"] == "Apparel").toList();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
          'Bestsellers',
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
                Tab(text: 'Apparel'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProductGrid(allProducts),
                _buildProductGrid(shoesOnly),
                _buildProductGrid(apparelOnly),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            showSortFilterBottomSheet(context);
          },
          backgroundColor: Colors.white,
          child: Icon(Icons.tune, color: Colors.black, size: 28),
        ),
      ),
    );
  }

  Widget _buildProductGrid(List<Map<String, dynamic>> products) {
    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No products found',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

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
        return _buildProductCard(
          imagePath: product["image"]!,
          name: product["name"]!,
          type: product["type"]!,
          price: product["price"]!,
          tag: product["tag"]!,
          description: product["description"]!,
          category: product["category"]!,
          additionalImages: List<String>.from(product["additionalImages"] ?? [product["image"]!]),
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
    required String category,
    required List<String> additionalImages,
  }) {
    final favourites = Provider.of<Favourites>(context);
    final product = {
      "image": imagePath,
      "name": name,
      "type": type,
      "price": price,
    };
    final isFavourite = favourites.isFavourite(product);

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
              additionalImages: additionalImages,
              isDarkTheme: false,
              category: category,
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
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        isFavourite ? Icons.favorite : Icons.favorite_border,
                        color: isFavourite ? Colors.black : Colors.grey,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                if (tag.isNotEmpty)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange[700],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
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