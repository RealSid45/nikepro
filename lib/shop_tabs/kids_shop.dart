import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import '../productDetail.dart';

class KidsShop extends StatefulWidget {
  final bool isDarkTheme;

  const KidsShop({super.key, this.isDarkTheme = false});

  @override
  State<KidsShop> createState() => _KidsShopState();
}

class _KidsShopState extends State<KidsShop> {
  String? _expandedTile;

  void _navigateToCategory(String category, String image) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => KidsProductListPage(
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
                  image: "assets/images/N9.png",
                  title: "Back to School",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Back to School", "assets/images/N9.png"),
                ),
                SizedBox(width: 12),
                _HighlightCard(
                  image: "assets/images/N10.png",
                  title: "Sports Essentials",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Sports Essentials", "assets/images/N10.png"),
                ),
                SizedBox(width: 12),
                _HighlightCard(
                  image: "assets/images/N3.png",
                  title: "Trending Now",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Trending Now", "assets/images/N3.png"),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Shop By Age",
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
                  image: "assets/images/N10.png",
                  title: "Toddlers (1-3)",
                  color: Color(0xFFFF9800),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Toddlers (1-3 years)", "assets/images/N10.png"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/N9.png",
                  title: "Kids (4-7)",
                  color: Color(0xFF2196F3),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Kids (4-7 years)", "assets/images/N9.png"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/N3.png",
                  title: "Youth (8-14)",
                  color: Color(0xFF4CAF50),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Youth (8-14 years)", "assets/images/N3.png"),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),

          Column(
            children: [
              _ExpandableShopTile(
                title: "Shoes",
                image: "assets/images/N9.png",
                isExpanded: _expandedTile == "Shoes",
                onTap: () => _toggleTile("Shoes"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "All Shoes",
                    onTap: () => _navigateToCategory("All Shoes", "assets/images/N9.png"),
                  ),
                  SubCategory(
                    name: "Baby & Toddler Shoes",
                    onTap: () => _navigateToCategory("Baby & Toddler Shoes", "assets/images/N10.png"),
                  ),
                  SubCategory(
                    name: "Little Kids' Shoes",
                    onTap: () => _navigateToCategory("Little Kids' Shoes", "assets/images/N9.png"),
                  ),
                  SubCategory(
                    name: "Big Kids' Shoes",
                    onTap: () => _navigateToCategory("Big Kids' Shoes", "assets/images/N3.png"),
                  ),
                  SubCategory(
                    name: "Air Force 1",
                    onTap: () => _navigateToCategory("Air Force 1", "assets/images/N1.png"),
                  ),
                  SubCategory(
                    name: "Air Max",
                    onTap: () => _navigateToCategory("Air Max", "assets/images/N4.png"),
                  ),
                  SubCategory(
                    name: "Air Jordan",
                    onTap: () => _navigateToCategory("Air Jordan", "assets/images/N2.png"),
                  ),
                  SubCategory(
                    name: "Running Shoes",
                    onTap: () => _navigateToCategory("Running Shoes", "assets/images/N7.png"),
                  ),
                  SubCategory(
                    name: "Basketball Shoes",
                    onTap: () => _navigateToCategory("Basketball Shoes", "assets/images/N9.png"),
                  ),
                  SubCategory(
                    name: "Sandals & Slides",
                    onTap: () => _navigateToCategory("Sandals & Slides", "assets/images/N3.png"),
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
                    name: "Tops & T-Shirts",
                    onTap: () => _navigateToCategory("Tops & T-Shirts", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Hoodies & Sweatshirts",
                    onTap: () => _navigateToCategory("Hoodies & Sweatshirts", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Jackets & Coats",
                    onTap: () => _navigateToCategory("Jackets & Coats", "assets/images/NL2.png"),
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
                    name: "Sports Bras",
                    onTap: () => _navigateToCategory("Sports Bras", "assets/images/NL2.png"),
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
                    name: "Hats & Caps",
                    onTap: () => _navigateToCategory("Hats & Caps", "assets/images/NL2.png"),
                  ),
                ],
              ),
              SizedBox(height: 8),
              _ExpandableShopTile(
                title: "Shop by Sport",
                image: "assets/images/N7.png",
                isExpanded: _expandedTile == "Shop by Sport",
                onTap: () => _toggleTile("Shop by Sport"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "Running",
                    onTap: () => _navigateToCategory("Running", "assets/images/N7.png"),
                  ),
                  SubCategory(
                    name: "Basketball",
                    onTap: () => _navigateToCategory("Basketball", "assets/images/N9.png"),
                  ),
                  SubCategory(
                    name: "Football",
                    onTap: () => _navigateToCategory("Football", "assets/images/N9.png"),
                  ),
                  SubCategory(
                    name: "Training",
                    onTap: () => _navigateToCategory("Training", "assets/images/N8.png"),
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
                  "Air Jordan",
                  onTap: () => _navigateToCategory("Air Jordan", "assets/images/N2.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/N4.png",
                  "Air Max",
                  onTap: () => _navigateToCategory("Air Max", "assets/images/N4.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/N3.png",
                  "Blazer",
                  onTap: () => _navigateToCategory("Blazer", "assets/images/N3.png"),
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
                  colors: [Colors.blue.shade800, Colors.transparent],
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

class KidsProductListPage extends StatefulWidget {
  final String category;
  final String headerImage;
  final bool isDarkTheme;

  const KidsProductListPage({
    super.key,
    required this.category,
    required this.headerImage,
    this.isDarkTheme = false,
  });

  @override
  State<KidsProductListPage> createState() => _KidsProductListPageState();
}

class _KidsProductListPageState extends State<KidsProductListPage> {
  List<Map<String, dynamic>> _getProductsForCategory() {
    final Map<String, List<Map<String, dynamic>>> categoryProducts = {
      'Air Force 1': [
        {'name': 'Nike Air Force 1 LE', 'price': '₹6,495', 'image': 'assets/images/N1.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Air Force 1 Mid', 'price': '₹7,295', 'image': 'assets/images/N2.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Air Force 1 LV8', 'price': '₹7,995', 'image': 'assets/images/N1.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Air Force 1 PS', 'price': '₹5,995', 'image': 'assets/images/N2.png', 'category': 'Little Kids\' Shoes'},
        {'name': 'Nike Air Force 1 TD', 'price': '₹4,995', 'image': 'assets/images/N1.png', 'category': 'Baby & Toddler Shoes'},
        {'name': 'Nike Air Force 1 GS', 'price': '₹6,995', 'image': 'assets/images/N2.png', 'category': 'Big Kids\' Shoes'},
      ],
      'Air Max': [
        {'name': 'Nike Air Max 90', 'price': '₹8,995', 'image': 'assets/images/N4.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Air Max 270', 'price': '₹9,995', 'image': 'assets/images/N1.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Air Max Excee', 'price': '₹7,495', 'image': 'assets/images/N4.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Air Max 1', 'price': '₹8,295', 'image': 'assets/images/N1.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Air Max 97', 'price': '₹11,995', 'image': 'assets/images/N4.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Nike Air Max SYSTM', 'price': '₹6,995', 'image': 'assets/images/N1.png', 'category': 'Kids\' Shoes'},
      ],
      'Air Jordan': [
        {'name': 'Air Jordan 1 Mid', 'price': '₹8,995', 'image': 'assets/images/N2.png', 'category': 'Kids\' Shoes'},
        {'name': 'Air Jordan 1 Low', 'price': '₹7,495', 'image': 'assets/images/N2.png', 'category': 'Kids\' Shoes'},
        {'name': 'Air Jordan 1 High', 'price': '₹10,995', 'image': 'assets/images/N2.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Jordan Max Aura 5', 'price': '₹8,495', 'image': 'assets/images/N2.png', 'category': 'Kids\' Shoes'},
        {'name': 'Jordan Flight', 'price': '₹6,995', 'image': 'assets/images/N2.png', 'category': 'Kids\' Shoes'},
        {'name': 'Air Jordan 4 Retro', 'price': '₹14,995', 'image': 'assets/images/N2.png', 'category': 'Big Kids\' Shoes'},
      ],
      'Running': [
        {'name': 'Nike Revolution 7', 'price': '₹4,995', 'image': 'assets/images/N7.png', 'category': 'Kids\' Running Shoes'},
        {'name': 'Nike Star Runner 4', 'price': '₹5,295', 'image': 'assets/images/N7.png', 'category': 'Kids\' Running Shoes'},
        {'name': 'Nike Flex Runner 2', 'price': '₹4,495', 'image': 'assets/images/N7.png', 'category': 'Kids\' Running Shoes'},
        {'name': 'Nike Pegasus 40', 'price': '₹8,995', 'image': 'assets/images/N7.png', 'category': 'Big Kids\' Running Shoes'},
        {'name': 'Nike Downshifter 13', 'price': '₹4,795', 'image': 'assets/images/N7.png', 'category': 'Kids\' Running Shoes'},
        {'name': 'Nike Winflo 10', 'price': '₹7,995', 'image': 'assets/images/N7.png', 'category': 'Big Kids\' Running Shoes'},
      ],
      'Basketball': [
        {'name': 'Nike Team Hustle D 11', 'price': '₹5,995', 'image': 'assets/images/N9.png', 'category': 'Kids\' Basketball Shoes'},
        {'name': 'Nike Precision 6', 'price': '₹6,495', 'image': 'assets/images/N9.png', 'category': 'Kids\' Basketball Shoes'},
        {'name': 'Nike Giannis Immortality 3', 'price': '₹7,995', 'image': 'assets/images/N9.png', 'category': 'Big Kids\' Basketball Shoes'},
        {'name': 'Nike LeBron Witness 8', 'price': '₹8,495', 'image': 'assets/images/N9.png', 'category': 'Big Kids\' Basketball Shoes'},
      ],
      'Football': [
        {'name': 'Nike Jr. Mercurial Vapor', 'price': '₹9,995', 'image': 'assets/images/N9.png', 'category': 'Kids\' Football Shoes'},
        {'name': 'Nike Jr. Phantom GT', 'price': '₹8,995', 'image': 'assets/images/N9.png', 'category': 'Kids\' Football Shoes'},
        {'name': 'Nike Jr. Tiempo Legend', 'price': '₹7,995', 'image': 'assets/images/N9.png', 'category': 'Kids\' Football Shoes'},
        {'name': 'Nike Jr. Superfly', 'price': '₹11,995', 'image': 'assets/images/N9.png', 'category': 'Big Kids\' Football Shoes'},
      ],
      'Training': [
        {'name': 'Nike Flex Plus', 'price': '₹4,495', 'image': 'assets/images/N8.png', 'category': 'Kids\' Training Shoes'},
        {'name': 'Nike Free RN', 'price': '₹5,995', 'image': 'assets/images/N8.png', 'category': 'Kids\' Training Shoes'},
        {'name': 'Nike Renew Run 4', 'price': '₹5,495', 'image': 'assets/images/N8.png', 'category': 'Kids\' Training Shoes'},
        {'name': 'Nike Metcon 8', 'price': '₹8,995', 'image': 'assets/images/N8.png', 'category': 'Big Kids\' Training Shoes'},
      ],
      'All Clothing': [
        {'name': 'Nike Dri-FIT T-Shirt', 'price': '₹1,495', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Tops'},
        {'name': 'Nike Sportswear Hoodie', 'price': '₹3,495', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Hoodies'},
        {'name': 'Nike Tech Fleece Joggers', 'price': '₹3,995', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Pants'},
        {'name': 'Nike Windrunner Jacket', 'price': '₹4,995', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Jackets'},
        {'name': 'Nike Pro Shorts', 'price': '₹1,695', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Shorts'},
        {'name': 'Nike Sports Bra', 'price': '₹1,995', 'image': 'assets/images/NL2.png', 'category': 'Girls\' Sports Bras'},
      ],
      'Tops & T-Shirts': [
        {'name': 'Nike Dri-FIT Legend Tee', 'price': '₹1,495', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Tops'},
        {'name': 'Nike Sportswear Tee', 'price': '₹1,295', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Tops'},
        {'name': 'Nike Pro Top', 'price': '₹1,795', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Tops'},
        {'name': 'Nike Training Top', 'price': '₹2,095', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Tops'},
      ],
      'Hoodies & Sweatshirts': [
        {'name': 'Nike Sportswear Club Hoodie', 'price': '₹3,495', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Hoodies'},
        {'name': 'Nike Tech Fleece Hoodie', 'price': '₹4,995', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Hoodies'},
        {'name': 'Nike Therma Hoodie', 'price': '₹3,995', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Hoodies'},
        {'name': 'Nike Air Pullover Hoodie', 'price': '₹3,795', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Hoodies'},
      ],
      'Pants & Joggers': [
        {'name': 'Nike Tech Fleece Joggers', 'price': '₹3,995', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Pants'},
        {'name': 'Nike Sportswear Pants', 'price': '₹2,995', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Pants'},
        {'name': 'Nike Club Fleece Joggers', 'price': '₹2,795', 'image': 'assets/images/NL2.png', 'category': 'Kids\' Pants'},
        {'name': 'Nike Pro Leggings', 'price': '₹2,295', 'image': 'assets/images/NL2.png', 'category': 'Girls\' Leggings'},
      ],
      'All Sale Items': [
        {'name': 'Nike Air Max 270 (Sale)', 'price': '₹6,995', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shoes', 'originalPrice': '₹9,995'},
        {'name': 'Nike Revolution (Sale)', 'price': '₹3,495', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shoes', 'originalPrice': '₹4,995'},
        {'name': 'Nike Hoodie (Sale)', 'price': '₹2,295', 'image': 'assets/images/N6.png', 'category': 'Kids\' Hoodies', 'originalPrice': '₹3,495'},
        {'name': 'Nike Shorts (Sale)', 'price': '₹1,095', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shorts', 'originalPrice': '₹1,695'},
        {'name': 'Nike Air Force 1 (Sale)', 'price': '₹4,495', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shoes', 'originalPrice': '₹6,495'},
        {'name': 'Nike T-Shirt (Sale)', 'price': '₹995', 'image': 'assets/images/N6.png', 'category': 'Kids\' Tops', 'originalPrice': '₹1,495'},
      ],
      'Shoes on Sale': [
        {'name': 'Nike Air Max 270 (Sale)', 'price': '₹6,995', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shoes', 'originalPrice': '₹9,995'},
        {'name': 'Nike Revolution (Sale)', 'price': '₹3,495', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shoes', 'originalPrice': '₹4,995'},
        {'name': 'Nike Air Force 1 (Sale)', 'price': '₹4,495', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shoes', 'originalPrice': '₹6,495'},
        {'name': 'Nike Star Runner (Sale)', 'price': '₹3,795', 'image': 'assets/images/N6.png', 'category': 'Kids\' Running Shoes', 'originalPrice': '₹5,295'},
      ],
      'Clothing on Sale': [
        {'name': 'Nike Hoodie (Sale)', 'price': '₹2,295', 'image': 'assets/images/N6.png', 'category': 'Kids\' Hoodies', 'originalPrice': '₹3,495'},
        {'name': 'Nike Shorts (Sale)', 'price': '₹1,095', 'image': 'assets/images/N6.png', 'category': 'Kids\' Shorts', 'originalPrice': '₹1,695'},
        {'name': 'Nike T-Shirt (Sale)', 'price': '₹995', 'image': 'assets/images/N6.png', 'category': 'Kids\' Tops', 'originalPrice': '₹1,495'},
        {'name': 'Nike Joggers (Sale)', 'price': '₹2,295', 'image': 'assets/images/N6.png', 'category': 'Kids\' Pants', 'originalPrice': '₹2,995'},
      ],
      'Blazer': [
        {'name': 'Nike Blazer Mid \'77', 'price': '₹6,295', 'image': 'assets/images/N3.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Blazer Low', 'price': '₹5,995', 'image': 'assets/images/N3.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Blazer High', 'price': '₹7,295', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Nike Blazer PS', 'price': '₹4,995', 'image': 'assets/images/N3.png', 'category': 'Little Kids\' Shoes'},
      ],
      'Baby & Toddler Shoes': [
        {'name': 'Nike Air Force 1 TD', 'price': '₹4,995', 'image': 'assets/images/N10.png', 'category': 'Baby & Toddler Shoes'},
        {'name': 'Nike Revolution 7 TD', 'price': '₹3,495', 'image': 'assets/images/N10.png', 'category': 'Baby & Toddler Shoes'},
        {'name': 'Nike Court Borough TD', 'price': '₹3,795', 'image': 'assets/images/N10.png', 'category': 'Baby & Toddler Shoes'},
        {'name': 'Nike Flex Runner 2 TD', 'price': '₹3,295', 'image': 'assets/images/N10.png', 'category': 'Baby & Toddler Shoes'},
      ],
      'Little Kids\' Shoes': [
        {'name': 'Nike Air Force 1 PS', 'price': '₹5,995', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Shoes'},
        {'name': 'Nike Revolution 7 PS', 'price': '₹4,295', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Shoes'},
        {'name': 'Nike Court Borough PS', 'price': '₹4,495', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Shoes'},
        {'name': 'Nike Star Runner 4 PS', 'price': '₹4,795', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Shoes'},
      ],
      'Big Kids\' Shoes': [
        {'name': 'Nike Air Force 1 GS', 'price': '₹6,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Nike Air Max 97 GS', 'price': '₹11,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Air Jordan 1 High GS', 'price': '₹10,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Nike Pegasus 40 GS', 'price': '₹8,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Running Shoes'},
      ],
      'Toddlers (1-3 years)': [
        {'name': 'Nike Air Force 1 TD', 'price': '₹4,995', 'image': 'assets/images/N10.png', 'category': 'Baby & Toddler Shoes'},
        {'name': 'Nike Revolution 7 TD', 'price': '₹3,495', 'image': 'assets/images/N10.png', 'category': 'Baby & Toddler Shoes'},
        {'name': 'Nike Flex Runner 2 TD', 'price': '₹3,295', 'image': 'assets/images/N10.png', 'category': 'Baby & Toddler Shoes'},
        {'name': 'Nike Baby Set', 'price': '₹2,495', 'image': 'assets/images/N10.png', 'category': 'Baby Clothing'},
      ],
      'Kids (4-7 years)': [
        {'name': 'Nike Air Force 1 PS', 'price': '₹5,995', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Shoes'},
        {'name': 'Nike Revolution 7 PS', 'price': '₹4,295', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Shoes'},
        {'name': 'Nike Team Hustle D 11 PS', 'price': '₹5,495', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Basketball Shoes'},
        {'name': 'Nike Sportswear Set', 'price': '₹2,995', 'image': 'assets/images/N9.png', 'category': 'Little Kids\' Clothing'},
      ],
      'Youth (8-14 years)': [
        {'name': 'Nike Air Force 1 GS', 'price': '₹6,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Air Jordan 1 High GS', 'price': '₹10,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Shoes'},
        {'name': 'Nike Pegasus 40 GS', 'price': '₹8,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Running Shoes'},
        {'name': 'Nike Tech Fleece Set', 'price': '₹7,995', 'image': 'assets/images/N3.png', 'category': 'Big Kids\' Clothing'},
      ],
      'Back to School': [
        {'name': 'Nike Revolution 7', 'price': '₹4,995', 'image': 'assets/images/N9.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Brasilia Backpack', 'price': '₹1,995', 'image': 'assets/images/N9.png', 'category': 'Kids\' Bags'},
        {'name': 'Nike Sportswear T-Shirt Pack', 'price': '₹2,495', 'image': 'assets/images/N9.png', 'category': 'Kids\' Tops'},
        {'name': 'Nike Air Force 1', 'price': '₹6,495', 'image': 'assets/images/N9.png', 'category': 'Kids\' Shoes'},
      ],
      'Sports Essentials': [
        {'name': 'Nike Team Hustle D 11', 'price': '₹5,995', 'image': 'assets/images/N10.png', 'category': 'Kids\' Basketball Shoes'},
        {'name': 'Nike Jr. Mercurial', 'price': '₹9,995', 'image': 'assets/images/N10.png', 'category': 'Kids\' Football Shoes'},
        {'name': 'Nike Star Runner 4', 'price': '₹5,295', 'image': 'assets/images/N10.png', 'category': 'Kids\' Running Shoes'},
        {'name': 'Nike Dri-FIT Set', 'price': '₹3,495', 'image': 'assets/images/N10.png', 'category': 'Kids\' Training Clothing'},
      ],
      'Trending Now': [
        {'name': 'Nike Air Max 270', 'price': '₹9,995', 'image': 'assets/images/N3.png', 'category': 'Kids\' Shoes'},
        {'name': 'Air Jordan 1 Mid', 'price': '₹8,995', 'image': 'assets/images/N3.png', 'category': 'Kids\' Shoes'},
        {'name': 'Nike Tech Fleece Hoodie', 'price': '₹4,995', 'image': 'assets/images/N3.png', 'category': 'Kids\' Hoodies'},
        {'name': 'Nike Blazer Mid', 'price': '₹6,295', 'image': 'assets/images/N3.png', 'category': 'Kids\' Shoes'},
      ],
    };

    if (categoryProducts.containsKey(widget.category)) {
      return categoryProducts[widget.category]!;
    }

    return [
      {'name': 'Nike Product 1', 'price': '₹4,995', 'image': 'assets/images/N9.png', 'category': widget.category},
      {'name': 'Nike Product 2', 'price': '₹5,495', 'image': 'assets/images/N10.png', 'category': widget.category},
      {'name': 'Nike Product 3', 'price': '₹6,295', 'image': 'assets/images/N3.png', 'category': widget.category},
      {'name': 'Nike Product 4', 'price': '₹7,995', 'image': 'assets/images/N1.png', 'category': widget.category},
      {'name': 'Nike Product 5', 'price': '₹8,495', 'image': 'assets/images/N2.png', 'category': widget.category},
      {'name': 'Nike Product 6', 'price': '₹9,995', 'image': 'assets/images/N4.png', 'category': widget.category},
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