import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import '../productDetail.dart';

class WomenShop extends StatefulWidget {
  final bool isDarkTheme;

  const WomenShop({super.key, this.isDarkTheme = false});

  @override
  State<WomenShop> createState() => _WomenShopState();
}

class _WomenShopState extends State<WomenShop> {
  String? _expandedTile;

  void _navigateToCategory(String category, String image) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WomenProductListPage(
          category: category,
          headerImage: image,
          isDarkTheme: widget.isDarkTheme,
        ),
      ),
    );
  }

  void _toggleTile(String title) {
    setState(() {
      _expandedTile = _expandedTile == title ? null : title;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkTheme ? Colors.black : Colors.white;
    final textColor = widget.isDarkTheme ? Colors.white : Colors.black;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "This Week's Highlights",
              style: TextStyle(
                fontSize: 24,
                color: textColor,
              ),
            ),
          ),
          SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _HighlightCard(
                  image: "assets/images/N5.png",
                  title: "New Arrivals",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("New Arrivals", "assets/images/N5.png"),
                ),
                SizedBox(width: 12),
                _HighlightCard(
                  image: "assets/images/NC1.png",
                  title: "Women's Collection",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Women's Collection", "assets/images/NC1.png"),
                ),
                SizedBox(width: 12),
                _HighlightCard(
                  image: "assets/images/N1.png",
                  title: "Air Force 1",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Air Force 1", "assets/images/N1.png"),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Shop By Activity",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _CategoryCard(
                  image: "assets/images/NS2.jpg",
                  title: "Yoga & Studio",
                  color: Color(0xFFE91E63),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Yoga & Studio", "assets/images/NS2.jpg"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/N7.png",
                  title: "Running",
                  color: Color(0xFF9C27B0),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Running", "assets/images/N7.png"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/N8.png",
                  title: "Training & Gym",
                  color: Color(0xFFFF5722),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Training & Gym", "assets/images/N8.png"),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),

          Column(
            children: [
              _ExpandableShopTile(
                title: "Shoes",
                image: "assets/images/N5.png",
                isExpanded: _expandedTile == "Shoes",
                onTap: () => _toggleTile("Shoes"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "App Early Access",
                    onTap: () => _navigateToCategory("App Early Access", "assets/images/N5.png"),
                  ),
                  SubCategory(
                    name: "All Shoes",
                    onTap: () => _navigateToCategory("All Shoes", "assets/images/N5.png"),
                  ),
                  SubCategory(
                    name: "Latest Sneakers",
                    onTap: () => _navigateToCategory("Latest Sneakers", "assets/images/NC1.png"),
                  ),
                  SubCategory(
                    name: "Air Max",
                    onTap: () => _navigateToCategory("Air Max", "assets/images/N4.png"),
                  ),
                  SubCategory(
                    name: "Air Force 1",
                    onTap: () => _navigateToCategory("Air Force 1", "assets/images/N1.png"),
                  ),
                  SubCategory(
                    name: "Air Jordan 1",
                    onTap: () => _navigateToCategory("Air Jordan 1", "assets/images/N2.png"),
                  ),
                  SubCategory(
                    name: "Dunk",
                    onTap: () => _navigateToCategory("Dunk", "assets/images/N2.png"),
                  ),
                  SubCategory(
                    name: "Lifestyle",
                    onTap: () => _navigateToCategory("Lifestyle", "assets/images/N5.png"),
                  ),
                  SubCategory(
                    name: "Running Shoes",
                    onTap: () => _navigateToCategory("Running Shoes", "assets/images/N7.png"),
                  ),
                  SubCategory(
                    name: "Training Shoes",
                    onTap: () => _navigateToCategory("Training Shoes", "assets/images/N8.png"),
                  ),
                  SubCategory(
                    name: "Sandals and Slides",
                    onTap: () => _navigateToCategory("Sandals and Slides", "assets/images/N3.png"),
                  ),
                ],
              ),
              SizedBox(height: 8),
              _ExpandableShopTile(
                title: "Clothing & Accessories",
                image: "assets/images/NL2.png",
                isExpanded: _expandedTile == "Clothing & Accessories",
                onTap: () => _toggleTile("Clothing & Accessories"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "All Clothing",
                    onTap: () => _navigateToCategory("All Clothing", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Sports Bras",
                    onTap: () => _navigateToCategory("Sports Bras", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Tops & T-Shirts",
                    onTap: () => _navigateToCategory("Tops & T-Shirts", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Hoodies & Sweatshirts",
                    onTap: () => _navigateToCategory("Hoodies & Sweatshirts", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Jackets",
                    onTap: () => _navigateToCategory("Jackets", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Leggings & Tights",
                    onTap: () => _navigateToCategory("Leggings & Tights", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Pants & Joggers",
                    onTap: () => _navigateToCategory("Pants & Joggers", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Shorts",
                    onTap: () => _navigateToCategory("Shorts", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Skirts & Dresses",
                    onTap: () => _navigateToCategory("Skirts & Dresses", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "All Accessories",
                    onTap: () => _navigateToCategory("All Accessories", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Bags & Backpacks",
                    onTap: () => _navigateToCategory("Bags & Backpacks", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Socks",
                    onTap: () => _navigateToCategory("Socks", "assets/images/NL2.png"),
                  ),
                ],
              ),
              SizedBox(height: 8),
              _ExpandableShopTile(
                title: "Sale",
                image: "assets/images/N6.png",
                isExpanded: _expandedTile == "Sale",
                onTap: () => _toggleTile("Sale"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "All Sale Items",
                    onTap: () => _navigateToCategory("All Sale Items", "assets/images/N6.png"),
                  ),
                  SubCategory(
                    name: "Shoes on Sale",
                    onTap: () => _navigateToCategory("Shoes on Sale", "assets/images/N6.png"),
                  ),
                  SubCategory(
                    name: "Clothing on Sale",
                    onTap: () => _navigateToCategory("Clothing on Sale", "assets/images/N6.png"),
                  ),
                  SubCategory(
                    name: "Accessories on Sale",
                    onTap: () => _navigateToCategory("Accessories on Sale", "assets/images/N6.png"),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Shop By Icons",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _IconCard(
                  "assets/images/N1.png",
                  "Air Force 1",
                  onTap: () => _navigateToCategory("Air Force 1", "assets/images/N1.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/N2.png",
                  "Dunk",
                  onTap: () => _navigateToCategory("Dunk", "assets/images/N2.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/N3.png",
                  "Blazer",
                  onTap: () => _navigateToCategory("Blazer", "assets/images/N3.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/N4.png",
                  "Air Max",
                  onTap: () => _navigateToCategory("Air Max", "assets/images/N4.png"),
                ),
              ],
            ),
          ),

          SizedBox(height: 32),
        ],
      ),
    );
  }
}

class SubCategory {
  final String name;
  final VoidCallback onTap;

  SubCategory({required this.name, required this.onTap});
}

class _ExpandableShopTile extends StatelessWidget {
  final String title;
  final String image;
  final bool isExpanded;
  final VoidCallback onTap;
  final bool isDark;
  final List<SubCategory> subCategories;

  const _ExpandableShopTile({
    required this.title,
    required this.image,
    required this.isExpanded,
    required this.onTap,
    required this.isDark,
    required this.subCategories,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black;
    final dropdownBg = isDark ? Colors.grey[900] : Colors.white;

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pink.shade800, Colors.transparent],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.white,
                    size: 28,
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: isExpanded ? (subCategories.length * 56.0) : 0,
          child: SingleChildScrollView(
            physics: NeverScrollableScrollPhysics(),
            child: Container(
              color: dropdownBg,
              child: Column(
                children: subCategories.map((subCat) {
                  return InkWell(
                    onTap: subCat.onTap,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
                            width: 1,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            subCat.name,
                            style: TextStyle(
                              fontSize: 16,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HighlightCard extends StatelessWidget {
  final String image;
  final String title;
  final bool isDark;
  final VoidCallback onTap;

  const _HighlightCard({
    required this.image,
    required this.title,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[900] : Colors.grey[200],
            ),
            child: ClipRRect(
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String image;
  final String title;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.image,
    required this.title,
    required this.color,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: color,
            ),
            child: ClipRRect(
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ],
    );
  }
}

class _IconCard extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback onTap;

  const _IconCard(this.image, this.title, {required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[200],
            ),
            child: ClipRRect(
              child: Image.asset(image, fit: BoxFit.contain),
            ),
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class WomenProductListPage extends StatefulWidget {
  final String category;
  final String headerImage;
  final bool isDarkTheme;

  const WomenProductListPage({
    super.key,
    required this.category,
    required this.headerImage,
    this.isDarkTheme = false,
  });

  @override
  State<WomenProductListPage> createState() => _WomenProductListPageState();
}

class _WomenProductListPageState extends State<WomenProductListPage> {
  List<Map<String, dynamic>> _getProductsForCategory() {
    final Map<String, List<Map<String, dynamic>>> categoryProducts = {
      'Air Force 1': [
        {'name': 'Nike Air Force 1 \'07', 'price': '₹8,995', 'image': 'assets/images/N1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Force 1 Mid', 'price': '₹9,695', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Force 1 Shadow', 'price': '₹10,795', 'image': 'assets/images/N1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Force 1 Pixel', 'price': '₹9,495', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Force 1 LV8', 'price': '₹9,995', 'image': 'assets/images/N1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Force 1 Sage', 'price': '₹10,295', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
      ],
      'Air Max': [
        {'name': 'Nike Air Max 270', 'price': '₹13,995', 'image': 'assets/images/N4.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Max 90', 'price': '₹11,995', 'image': 'assets/images/N1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Max 97', 'price': '₹15,995', 'image': 'assets/images/N4.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Max 1', 'price': '₹12,295', 'image': 'assets/images/N1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Max 2021', 'price': '₹16,995', 'image': 'assets/images/N4.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Air Max Verona', 'price': '₹11,795', 'image': 'assets/images/N1.png', 'category': 'Women\'s Shoes'},
      ],
      'Dunk': [
        {'name': 'Nike Dunk Low', 'price': '₹9,695', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Dunk High', 'price': '₹10,295', 'image': 'assets/images/N3.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Dunk Low Retro', 'price': '₹8,995', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Dunk Low Disrupt', 'price': '₹9,495', 'image': 'assets/images/N3.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Dunk High Rebel', 'price': '₹10,795', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Dunk Low Premium', 'price': '₹10,295', 'image': 'assets/images/N3.png', 'category': 'Women\'s Shoes'},
      ],
      'Running': [
        {'name': 'Nike React Infinity Run', 'price': '₹12,795', 'image': 'assets/images/N7.png', 'category': 'Women\'s Running Shoes'},
        {'name': 'Nike Pegasus 40', 'price': '₹11,995', 'image': 'assets/images/N7.png', 'category': 'Women\'s Running Shoes'},
        {'name': 'Nike Zoom Fly 5', 'price': '₹13,995', 'image': 'assets/images/N7.png', 'category': 'Women\'s Running Shoes'},
        {'name': 'Nike Vaporfly Next', 'price': '₹19,995', 'image': 'assets/images/N7.png', 'category': 'Women\'s Running Shoes'},
        {'name': 'Nike Free Run 5.0', 'price': '₹9,995', 'image': 'assets/images/N7.png', 'category': 'Women\'s Running Shoes'},
        {'name': 'Nike Structure 25', 'price': '₹10,995', 'image': 'assets/images/N7.png', 'category': 'Women\'s Running Shoes'},
      ],
      'Yoga & Studio': [
        {'name': 'Nike Studio Wrap', 'price': '₹4,995', 'image': 'assets/images/NS2.jpg', 'category': 'Women\'s Studio Shoes'},
        {'name': 'Nike Free TR', 'price': '₹9,295', 'image': 'assets/images/NS2.jpg', 'category': 'Women\'s Training Shoes'},
        {'name': 'Nike SuperRep Go 3', 'price': '₹9,995', 'image': 'assets/images/NS2.jpg', 'category': 'Women\'s Training Shoes'},
        {'name': 'Nike Metcon 8', 'price': '₹11,895', 'image': 'assets/images/NS2.jpg', 'category': 'Women\'s Training Shoes'},
      ],
      'Training & Gym': [
        {'name': 'Nike Metcon 8', 'price': '₹11,895', 'image': 'assets/images/N8.png', 'category': 'Women\'s Training Shoes'},
        {'name': 'Nike Free Metcon 5', 'price': '₹10,995', 'image': 'assets/images/N8.png', 'category': 'Women\'s Training Shoes'},
        {'name': 'Nike SuperRep Go 3', 'price': '₹9,995', 'image': 'assets/images/N8.png', 'category': 'Women\'s Training Shoes'},
        {'name': 'Nike React Metcon', 'price': '₹11,495', 'image': 'assets/images/N8.png', 'category': 'Women\'s Training Shoes'},
        {'name': 'Nike Air Zoom SuperRep', 'price': '₹10,295', 'image': 'assets/images/N8.png', 'category': 'Women\'s Training Shoes'},
        {'name': 'Nike Renew In-Season', 'price': '₹7,995', 'image': 'assets/images/N8.png', 'category': 'Women\'s Training Shoes'},
      ],
      'All Clothing': [
        {'name': 'Nike Dri-FIT One Tank', 'price': '₹2,295', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Tops'},
        {'name': 'Nike Swoosh Sports Bra', 'price': '₹2,695', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Sports Bras'},
        {'name': 'Nike Sportswear Hoodie', 'price': '₹4,995', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Hoodies'},
        {'name': 'Nike Fast Leggings', 'price': '₹3,795', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Leggings'},
        {'name': 'Nike Windrunner Jacket', 'price': '₹6,995', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Jackets'},
        {'name': 'Nike Pro Shorts', 'price': '₹2,295', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Shorts'},
      ],
      'Sports Bras': [
        {'name': 'Nike Swoosh Sports Bra', 'price': '₹2,695', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Sports Bras'},
        {'name': 'Nike Dri-FIT Indy', 'price': '₹2,395', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Sports Bras'},
        {'name': 'Nike Alpha High-Support', 'price': '₹4,295', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Sports Bras'},
        {'name': 'Nike Dri-FIT Alate', 'price': '₹3,195', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Sports Bras'},
      ],
      'Tops & T-Shirts': [
        {'name': 'Nike Dri-FIT One Tank', 'price': '₹2,295', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Tops'},
        {'name': 'Nike Sportswear Essential Tee', 'price': '₹1,995', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Tops'},
        {'name': 'Nike Pro Top', 'price': '₹2,795', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Tops'},
        {'name': 'Nike Training Top', 'price': '₹3,295', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Tops'},
      ],
      'Hoodies & Sweatshirts': [
        {'name': 'Nike Sportswear Club Hoodie', 'price': '₹4,995', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Hoodies'},
        {'name': 'Nike Tech Fleece Hoodie', 'price': '₹6,995', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Hoodies'},
        {'name': 'Nike Therma-FIT Hoodie', 'price': '₹5,495', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Hoodies'},
        {'name': 'Nike Phoenix Fleece', 'price': '₹4,495', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Hoodies'},
      ],
      'Leggings & Tights': [
        {'name': 'Nike Fast Leggings', 'price': '₹3,795', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Leggings'},
        {'name': 'Nike One Leggings', 'price': '₹3,495', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Leggings'},
        {'name': 'Nike Pro 365 Leggings', 'price': '₹3,295', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Leggings'},
        {'name': 'Nike Zenvy Leggings', 'price': '₹7,995', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Leggings'},
      ],
      'Skirts & Dresses': [
        {'name': 'Nike Club Skirt', 'price': '₹3,495', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Skirts'},
        {'name': 'Nike Dri-FIT Victory Skirt', 'price': '₹3,795', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Skirts'},
        {'name': 'Nike Court Dress', 'price': '₹4,995', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Dresses'},
        {'name': 'Nike Sportswear Dress', 'price': '₹4,495', 'image': 'assets/images/NL2.png', 'category': 'Women\'s Dresses'},
      ],
      'All Sale Items': [
        {'name': 'Nike Air Max 270 (Sale)', 'price': '₹9,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Shoes', 'originalPrice': '₹13,995'},
        {'name': 'Nike Dunk Low (Sale)', 'price': '₹6,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Shoes', 'originalPrice': '₹9,695'},
        {'name': 'Nike Hoodie (Sale)', 'price': '₹2,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Hoodies', 'originalPrice': '₹4,995'},
        {'name': 'Nike Leggings (Sale)', 'price': '₹2,295', 'image': 'assets/images/N6.png', 'category': 'Women\'s Leggings', 'originalPrice': '₹3,795'},
        {'name': 'Nike React Infinity (Sale)', 'price': '₹8,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Running Shoes', 'originalPrice': '₹12,795'},
        {'name': 'Nike Sports Bra (Sale)', 'price': '₹1,695', 'image': 'assets/images/N6.png', 'category': 'Women\'s Sports Bras', 'originalPrice': '₹2,695'},
      ],
      'Shoes on Sale': [
        {'name': 'Nike Air Max 270 (Sale)', 'price': '₹9,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Shoes', 'originalPrice': '₹13,995'},
        {'name': 'Nike Dunk Low (Sale)', 'price': '₹6,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Shoes', 'originalPrice': '₹9,695'},
        {'name': 'Nike React Infinity (Sale)', 'price': '₹8,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Running Shoes', 'originalPrice': '₹12,795'},
        {'name': 'Nike Air Force 1 (Sale)', 'price': '₹6,495', 'image': 'assets/images/N6.png', 'category': 'Women\'s Shoes', 'originalPrice': '₹8,995'},
      ],
      'Clothing on Sale': [
        {'name': 'Nike Hoodie (Sale)', 'price': '₹2,995', 'image': 'assets/images/N6.png', 'category': 'Women\'s Hoodies', 'originalPrice': '₹4,995'},
        {'name': 'Nike Leggings (Sale)', 'price': '₹2,295', 'image': 'assets/images/N6.png', 'category': 'Women\'s Leggings', 'originalPrice': '₹3,795'},
        {'name': 'Nike Sports Bra (Sale)', 'price': '₹1,695', 'image': 'assets/images/N6.png', 'category': 'Women\'s Sports Bras', 'originalPrice': '₹2,695'},
        {'name': 'Nike T-Shirt (Sale)', 'price': '₹1,295', 'image': 'assets/images/N6.png', 'category': 'Women\'s Tops', 'originalPrice': '₹2,295'},
      ],
      'Blazer': [
        {'name': 'Nike Blazer Mid \'77', 'price': '₹8,295', 'image': 'assets/images/N3.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Blazer Low', 'price': '₹7,995', 'image': 'assets/images/N3.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Blazer High', 'price': '₹9,295', 'image': 'assets/images/N3.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Blazer Platform', 'price': '₹8,795', 'image': 'assets/images/N3.png', 'category': 'Women\'s Shoes'},
      ],
      'Air Jordan 1': [
        {'name': 'Air Jordan 1 Mid', 'price': '₹11,995', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Air Jordan 1 High', 'price': '₹14,995', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Air Jordan 1 Low', 'price': '₹9,995', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
        {'name': 'Air Jordan 1 Zoom', 'price': '₹15,995', 'image': 'assets/images/N2.png', 'category': 'Women\'s Shoes'},
      ],
      'Latest Sneakers': [
        {'name': 'Nike Air Max SYSTM', 'price': '₹8,695', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike React Vision', 'price': '₹11,995', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike ZoomX Invincible', 'price': '₹16,995', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Running Shoes'},
        {'name': 'Nike Ispa Sense', 'price': '₹12,495', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Shoes'},
      ],
      'New Arrivals': [
        {'name': 'Nike Air Max Pulse', 'price': '₹13,995', 'image': 'assets/images/N5.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Dunk Low Retro SE', 'price': '₹9,995', 'image': 'assets/images/N5.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Fast Leggings', 'price': '₹3,795', 'image': 'assets/images/N5.png', 'category': 'Women\'s Leggings'},
        {'name': 'Nike Swoosh Sports Bra', 'price': '₹2,695', 'image': 'assets/images/N5.png', 'category': 'Women\'s Sports Bras'},
      ],
      'Women\'s Collection': [
        {'name': 'Nike Air Force 1 Shadow', 'price': '₹10,795', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Dunk Low Disrupt', 'price': '₹9,495', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Shoes'},
        {'name': 'Nike Phoenix Fleece', 'price': '₹4,495', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Hoodies'},
        {'name': 'Nike Zenvy Leggings', 'price': '₹7,995', 'image': 'assets/images/NC1.png', 'category': 'Women\'s Leggings'},
      ],
    };

    if (categoryProducts.containsKey(widget.category)) {
      return categoryProducts[widget.category]!;
    }

    return [
      {'name': 'Nike Product 1', 'price': '₹8,995', 'image': 'assets/images/N5.png', 'category': widget.category},
      {'name': 'Nike Product 2', 'price': '₹9,695', 'image': 'assets/images/N1.png', 'category': widget.category},
      {'name': 'Nike Product 3', 'price': '₹10,295', 'image': 'assets/images/N2.png', 'category': widget.category},
      {'name': 'Nike Product 4', 'price': '₹11,895', 'image': 'assets/images/N7.png', 'category': widget.category},
      {'name': 'Nike Product 5', 'price': '₹12,795', 'image': 'assets/images/N8.png', 'category': widget.category},
      {'name': 'Nike Product 6', 'price': '₹13,995', 'image': 'assets/images/NS2.jpg', 'category': widget.category},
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

            // Product Grid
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
                    originalPrice: product['originalPrice'],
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