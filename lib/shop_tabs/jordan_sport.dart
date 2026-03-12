import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import '../productDetail.dart';

class JordanSport extends StatefulWidget {
  final bool isDarkTheme;

  const JordanSport({super.key, this.isDarkTheme = true});

  @override
  State<JordanSport> createState() => _JordanSportState();
}

class _JordanSportState extends State<JordanSport> {
  void _navigateToCategory(String category, String image) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JordanProductListPage(
          category: category,
          headerImage: image,
          isDarkTheme: widget.isDarkTheme,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Performance Gear",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _SportCard(
                  image: "assets/images/J2.png",
                  title: "Basketball",
                  subtitle: "Court Ready",
                  onTap: () => _navigateToCategory("Basketball", "assets/images/J2.png"),
                ),
                SizedBox(width: 12),
                _SportCard(
                  image: "assets/images/J4.png",
                  title: "Training",
                  subtitle: "Peak Performance",
                  onTap: () => _navigateToCategory("Training", "assets/images/J4.png"),
                ),
                SizedBox(width: 12),
                _SportCard(
                  image: "assets/images/J6.png",
                  title: "Running",
                  subtitle: "Go The Distance",
                  onTap: () => _navigateToCategory("Running", "assets/images/J6.png"),
                ),
              ],
            ),
          ),

          SizedBox(height: 32),

          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Shop by Sport",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                InkWell(
                  onTap: () => _navigateToCategory("Basketball", "assets/images/J2.png"),
                  child: _SportTile("Basketball", "assets/images/J2.png"),
                ),
                SizedBox(height: 12),
                InkWell(
                  onTap: () => _navigateToCategory("Training & Gym", "assets/images/J4.png"),
                  child: _SportTile("Training & Gym", "assets/images/J4.png"),
                ),
                SizedBox(height: 12),
                InkWell(
                  onTap: () => _navigateToCategory("Running", "assets/images/J6.png"),
                  child: _SportTile("Running", "assets/images/J6.png"),
                ),
                SizedBox(height: 12),
                InkWell(
                  onTap: () => _navigateToCategory("Lifestyle", "assets/images/J1.png"),
                  child: _SportTile("Lifestyle", "assets/images/J1.png"),
                ),
              ],
            ),
          ),

          SizedBox(height: 32),

          InkWell(
            onTap: () => _navigateToCategory("Train Like a Pro", "assets/images/J2.png"),
            child: Container(
              margin: EdgeInsets.all(16),
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [Color(0xFF1a1a4d), Color(0xFF2d1b4e)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Train Like a Pro",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Performance gear for athletes",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SportCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SportCard({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 260,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey[900],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[400],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SportTile extends StatelessWidget {
  final String title;
  final String image;

  const _SportTile(this.title, this.image);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        padding: EdgeInsets.all(20),
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class JordanProductListPage extends StatefulWidget {
  final String category;
  final String headerImage;
  final bool isDarkTheme;

  const JordanProductListPage({
    super.key,
    required this.category,
    required this.headerImage,
    this.isDarkTheme = true,
  });

  @override
  State<JordanProductListPage> createState() => _JordanProductListPageState();
}

class _JordanProductListPageState extends State<JordanProductListPage> {
  List<Map<String, dynamic>> _getProductsForCategory() {
    final Map<String, List<Map<String, dynamic>>> categoryProducts = {
      'Basketball': [
        {'name': 'Air Jordan XXXVIII', 'price': '₹16,995', 'image': 'assets/images/J2.png', 'category': 'Basketball Shoes'},
        {'name': 'Jordan Luka 2', 'price': '₹12,995', 'image': 'assets/images/J2.png', 'category': 'Basketball Shoes'},
        {'name': 'Air Jordan XXXVII', 'price': '₹15,995', 'image': 'assets/images/J2.png', 'category': 'Basketball Shoes'},
        {'name': 'Jordan Zion 3', 'price': '₹11,995', 'image': 'assets/images/J2.png', 'category': 'Basketball Shoes'},
        {'name': 'Jordan Tatum 2', 'price': '₹10,995', 'image': 'assets/images/J2.png', 'category': 'Basketball Shoes'},
        {'name': 'Air Jordan 1 Mid', 'price': '₹11,995', 'image': 'assets/images/J1.png', 'category': 'Basketball Shoes'},
      ],
      'Training': [
        {'name': 'Jordan Stay Loyal 3', 'price': '₹8,995', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Max Aura 5', 'price': '₹9,995', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Trainer Pro', 'price': '₹10,995', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Delta 3', 'price': '₹11,295', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Air Cadence', 'price': '₹9,495', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Flight Essentials', 'price': '₹8,495', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
      ],
      'Training & Gym': [
        {'name': 'Jordan Stay Loyal 3', 'price': '₹8,995', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Max Aura 5', 'price': '₹9,995', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Trainer Pro', 'price': '₹10,995', 'image': 'assets/images/J4.png', 'category': 'Training Shoes'},
        {'name': 'Jordan Dri-FIT Sport Tee', 'price': '₹2,995', 'image': 'assets/images/J4.png', 'category': 'Training Apparel'},
        {'name': 'Jordan Flight Fleece Pants', 'price': '₹5,995', 'image': 'assets/images/J4.png', 'category': 'Training Apparel'},
        {'name': 'Jordan Essentials Shorts', 'price': '₹3,495', 'image': 'assets/images/J4.png', 'category': 'Training Apparel'},
      ],
      'Running': [
        {'name': 'Jordan Why Not Zer0.6', 'price': '₹13,995', 'image': 'assets/images/J6.png', 'category': 'Running Shoes'},
        {'name': 'Jordan Trunner Ultimate', 'price': '₹10,995', 'image': 'assets/images/J6.png', 'category': 'Running Shoes'},
        {'name': 'Jordan Air Cadence', 'price': '₹9,995', 'image': 'assets/images/J6.png', 'category': 'Running Shoes'},
        {'name': 'Jordan Delta Speed', 'price': '₹11,495', 'image': 'assets/images/J6.png', 'category': 'Running Shoes'},
        {'name': 'Jordan Flight Runner', 'price': '₹8,795', 'image': 'assets/images/J6.png', 'category': 'Running Shoes'},
        {'name': 'Jordan React Elevation', 'price': '₹12,295', 'image': 'assets/images/J6.png', 'category': 'Running Shoes'},
      ],
      'Lifestyle': [
        {'name': 'Air Jordan 1 Low', 'price': '₹9,995', 'image': 'assets/images/J1.png', 'category': 'Lifestyle Shoes'},
        {'name': 'Air Jordan 1 Mid', 'price': '₹11,995', 'image': 'assets/images/J1.png', 'category': 'Lifestyle Shoes'},
        {'name': 'Air Jordan 4 Retro', 'price': '₹17,995', 'image': 'assets/images/J1.png', 'category': 'Lifestyle Shoes'},
        {'name': 'Air Jordan 11 Retro', 'price': '₹19,995', 'image': 'assets/images/J1.png', 'category': 'Lifestyle Shoes'},
        {'name': 'Jordan MA2', 'price': '₹10,295', 'image': 'assets/images/J1.png', 'category': 'Lifestyle Shoes'},
        {'name': 'Jordan Series ES', 'price': '₹8,495', 'image': 'assets/images/J1.png', 'category': 'Lifestyle Shoes'},
      ],
      'Train Like a Pro': [
        {'name': 'Jordan XXXVIII PF', 'price': '₹17,995', 'image': 'assets/images/J2.png', 'category': 'Elite Performance'},
        {'name': 'Jordan Luka 2 PF', 'price': '₹13,995', 'image': 'assets/images/J2.png', 'category': 'Elite Performance'},
        {'name': 'Jordan Flight MVP', 'price': '₹12,495', 'image': 'assets/images/J4.png', 'category': 'Elite Performance'},
        {'name': 'Jordan Sport DNA', 'price': '₹4,995', 'image': 'assets/images/J4.png', 'category': 'Performance Apparel'},
        {'name': 'Jordan Flight Heritage', 'price': '₹5,995', 'image': 'assets/images/J1.png', 'category': 'Performance Apparel'},
        {'name': 'Jordan Dri-FIT Air', 'price': '₹3,495', 'image': 'assets/images/J6.png', 'category': 'Performance Apparel'},
      ],
    };

    if (categoryProducts.containsKey(widget.category)) {
      return categoryProducts[widget.category]!;
    }

    return [
      {'name': 'Jordan Product 1', 'price': '₹9,995', 'image': 'assets/images/J1.png', 'category': widget.category},
      {'name': 'Jordan Product 2', 'price': '₹11,995', 'image': 'assets/images/J2.png', 'category': widget.category},
      {'name': 'Jordan Product 3', 'price': '₹13,995', 'image': 'assets/images/J4.png', 'category': widget.category},
      {'name': 'Jordan Product 4', 'price': '₹15,995', 'image': 'assets/images/J6.png', 'category': widget.category},
      {'name': 'Jordan Product 5', 'price': '₹10,495', 'image': 'assets/images/J1.png', 'category': widget.category},
      {'name': 'Jordan Product 6', 'price': '₹12,495', 'image': 'assets/images/J2.png', 'category': widget.category},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkTheme ? Colors.black : Colors.white;
    final textColor = widget.isDarkTheme ? Colors.white : Colors.black;
    final cardColor = widget.isDarkTheme ? Colors.grey[900] : Colors.grey[100];
    final products = _getProductsForCategory();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.category,
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_bag_outlined, color: textColor),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(widget.headerImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomLeft,
                child: Text(
                  widget.category,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${products.length} Products',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.filter_list, size: 20),
                        label: Text('Filter'),
                        style: TextButton.styleFrom(
                          foregroundColor: textColor,
                        ),
                      ),
                      SizedBox(width: 8),
                      TextButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.sort, size: 20),
                        label: Text('Sort'),
                        style: TextButton.styleFrom(
                          foregroundColor: textColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    name: product['name'],
                    price: product['price'],
                    image: product['image'],
                    category: product['category'],
                    isDark: widget.isDarkTheme,
                    cardColor: cardColor!,
                    textColor: textColor,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String image;
  final String category;
  final String? originalPrice;
  final bool isDark;
  final Color cardColor;
  final Color textColor;

  const ProductCard({
    Key? key,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.originalPrice,
    required this.isDark,
    required this.cardColor,
    required this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isOnSale = originalPrice != null;
    final favourites = Provider.of<Favourites>(context);

    final product = {
      "image": image,
      "name": name,
      "type": category,
      "price": price,
    };

    final isFavorite = favourites.isFavourite(product);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(
              image: image,
              name: name,
              type: category,
              price: price,
              isDarkTheme: isDark,
              description: "Premium quality product with superior comfort and style. "
                  "Designed for everyday wear with modern aesthetics.",
              additionalImages: [
                image,
              ],
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Image.asset(
                        image,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () {
                          favourites.toggleFavourite(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFavorite
                                    ? "$name removed from favorites"
                                    : "$name added to favorites",
                              ),
                              duration: const Duration(seconds: 2),
                              backgroundColor: isDark
                                  ? Colors.grey[800]
                                  : Colors.black,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            size: 20,
                            color: isFavorite ? Colors.black : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category,
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor.withOpacity(0.6),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8),
                  if (isOnSale)
                    Row(
                      children: [
                        Text(
                          price,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          originalPrice!,
                          style: TextStyle(
                            fontSize: 14,
                            color: textColor.withOpacity(0.5),
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    )
                  else
                    Text(
                      price,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textColor,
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