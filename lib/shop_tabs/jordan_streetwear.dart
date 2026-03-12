import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import '../productDetail.dart';

class JordanStreetwear extends StatefulWidget {
  final bool isDarkTheme;

  const JordanStreetwear({super.key, this.isDarkTheme = true});

  @override
  State<JordanStreetwear> createState() => _JordanStreetwearState();
}

class _JordanStreetwearState extends State<JordanStreetwear> {
  String? _expandedTile;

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
              "Best of Jordan",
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
                  image: "assets/images/J1.png",
                  title: "New Arrivals",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("New Arrivals", "assets/images/J1.png"),
                ),
                SizedBox(width: 12),
                _HighlightCard(
                  image: "assets/images/J2.png",
                  title: "Jordan Trunner O/S",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Jordan Trunner O/S", "assets/images/J2.png"),
                ),
                SizedBox(width: 12),
                _HighlightCard(
                  image: "assets/images/J11.png",
                  title: "Jordan Flight Court",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Jordan Flight Court", "assets/images/J11.png"),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Shop By Collection",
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
                  image: "assets/images/J4.png",
                  title: "Men",
                  color: Color(0xFF8B4513),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Men", "assets/images/J4.png"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/J6.png",
                  title: "Women",
                  color: Color(0xFFD2691E),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Women", "assets/images/J6.png"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/J3.png",
                  title: "Kids",
                  color: Color(0xFFCD853F),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Kids", "assets/images/J3.png"),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),

          Column(
            children: [
              _ExpandableShopTile(
                title: "Shoes",
                image: "assets/images/J1.png",
                isExpanded: _expandedTile == "Shoes",
                onTap: () => _toggleTile("Shoes"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "All Shoes",
                    onTap: () => _navigateToCategory("All Shoes", "assets/images/J1.png"),
                  ),
                  SubCategory(
                    name: "Air Jordan 1",
                    onTap: () => _navigateToCategory("Air Jordan 1", "assets/images/J1.png"),
                  ),
                  SubCategory(
                    name: "Air Jordan 4",
                    onTap: () => _navigateToCategory("Air Jordan 4", "assets/images/J4.png"),
                  ),
                  SubCategory(
                    name: "Air Jordan 5",
                    onTap: () => _navigateToCategory("Air Jordan 5", "assets/images/J6.png"),
                  ),
                  SubCategory(
                    name: "Air Jordan 11",
                    onTap: () => _navigateToCategory("Air Jordan 11", "assets/images/J11.png"),
                  ),
                  SubCategory(
                    name: "Jordan Retro",
                    onTap: () => _navigateToCategory("Jordan Retro", "assets/images/J1.png"),
                  ),
                  SubCategory(
                    name: "Jordan Low Top",
                    onTap: () => _navigateToCategory("Jordan Low Top", "assets/images/J2.png"),
                  ),
                  SubCategory(
                    name: "Jordan High Top",
                    onTap: () => _navigateToCategory("Jordan High Top", "assets/images/J1.png"),
                  ),
                  SubCategory(
                    name: "Jordan Slides",
                    onTap: () => _navigateToCategory("Jordan Slides", "assets/images/J3.png"),
                  ),
                ],
              ),
              SizedBox(height: 8),
              _ExpandableShopTile(
                title: "Clothing & Accessories",
                image: "assets/images/JC1.png",
                isExpanded: _expandedTile == "Clothing & Accessories",
                onTap: () => _toggleTile("Clothing & Accessories"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "All Clothing",
                    onTap: () => _navigateToCategory("All Clothing", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "Jerseys & Tops",
                    onTap: () => _navigateToCategory("Jerseys & Tops", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "Hoodies & Sweatshirts",
                    onTap: () => _navigateToCategory("Hoodies & Sweatshirts", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "Jackets & Outerwear",
                    onTap: () => _navigateToCategory("Jackets & Outerwear", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "Pants & Joggers",
                    onTap: () => _navigateToCategory("Pants & Joggers", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "Shorts",
                    onTap: () => _navigateToCategory("Shorts", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "All Accessories",
                    onTap: () => _navigateToCategory("All Accessories", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "Bags & Backpacks",
                    onTap: () => _navigateToCategory("Bags & Backpacks", "assets/images/JC1.png"),
                  ),
                  SubCategory(
                    name: "Hats & Caps",
                    onTap: () => _navigateToCategory("Hats & Caps", "assets/images/JC1.png"),
                  ),
                ],
              ),
              SizedBox(height: 8),
              _ExpandableShopTile(
                title: "Collections",
                image: "assets/images/J11.png",
                isExpanded: _expandedTile == "Collections",
                onTap: () => _toggleTile("Collections"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "Jordan Flight Court",
                    onTap: () => _navigateToCategory("Jordan Flight Court", "assets/images/J11.png"),
                  ),
                  SubCategory(
                    name: "Jordan Sport",
                    onTap: () => _navigateToCategory("Jordan Sport", "assets/images/J2.png"),
                  ),
                  SubCategory(
                    name: "Jordan Essentials",
                    onTap: () => _navigateToCategory("Jordan Essentials", "assets/images/J4.png"),
                  ),
                  SubCategory(
                    name: "Jordan Brand",
                    onTap: () => _navigateToCategory("Jordan Brand", "assets/images/J1.png"),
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
                  "assets/images/J1.png",
                  "Air Jordan 1",
                  onTap: () => _navigateToCategory("Air Jordan 1", "assets/images/J1.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/J4.png",
                  "Air Jordan 4",
                  onTap: () => _navigateToCategory("Air Jordan 4", "assets/images/J4.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/J11.png",
                  "Air Jordan 11",
                  onTap: () => _navigateToCategory("Air Jordan 11", "assets/images/J11.png"),
                ),
                SizedBox(width: 12),
                _IconCard(
                  "assets/images/J2.png",
                  "Jordan Sport",
                  onTap: () => _navigateToCategory("Jordan Sport", "assets/images/J2.png"),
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
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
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
      'Air Jordan 1': [
        {'name': 'Air Jordan 1 Mid SE', 'price': '₹11,895', 'image': 'assets/images/J1.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 1 High', 'price': '₹14,995', 'image': 'assets/images/J1.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 1 Low', 'price': '₹9,995', 'image': 'assets/images/J1.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 1 Brooklyn Lava', 'price': '₹16,995', 'image': 'assets/images/J1.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 1 Retro High OG', 'price': '₹18,995', 'image': 'assets/images/J1.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 1 Mid White', 'price': '₹11,295', 'image': 'assets/images/J1.png', 'category': 'Men\'s Shoes'},
      ],
      'Air Jordan 4': [
        {'name': 'Air Jordan 4 Retro', 'price': '₹19,495', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 4 Military Blue', 'price': '₹19,995', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 4 White Cement', 'price': '₹20,495', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 4 Black Cat', 'price': '₹21,995', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 4 Fire Red', 'price': '₹19,795', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 4 Bred', 'price': '₹20,995', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
      ],
      'Air Jordan 5': [
        {'name': 'Air Jordan 5 Reps', 'price': '₹19,295', 'image': 'assets/images/J6.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 5 Fire Red', 'price': '₹18,995', 'image': 'assets/images/J6.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 5 Grape', 'price': '₹19,795', 'image': 'assets/images/J6.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 5 Retro', 'price': '₹18,495', 'image': 'assets/images/J6.png', 'category': 'Men\'s Shoes'},
      ],
      'Air Jordan 11': [
        {'name': 'Air Jordan 11 Retro', 'price': '₹20,295', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 11 Concord', 'price': '₹21,995', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 11 Space Jam', 'price': '₹22,495', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 11 Bred', 'price': '₹21,295', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 11 Low', 'price': '₹17,995', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 11 Cool Grey', 'price': '₹20,995', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
      ],
      'Jordan Sport': [
        {'name': 'Jordan Session SE', 'price': '₹6,695', 'image': 'assets/images/J2.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Flight Sport', 'price': '₹9,295', 'image': 'assets/images/J2.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Max Aura 5', 'price': '₹10,795', 'image': 'assets/images/J2.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Delta 3', 'price': '₹11,995', 'image': 'assets/images/J2.png', 'category': 'Men\'s Shoes'},
      ],
      'Jordan Flight Court': [
        {'name': 'Jordan Courtside 23', 'price': '₹11,495', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan CMFT', 'price': '₹7,295', 'image': 'assets/images/J3.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Air 200E', 'price': '₹8,995', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Stay Loyal 3', 'price': '₹9,995', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
      ],
      'Men': [
        {'name': 'Air Jordan 1 Mid SE', 'price': '₹11,895', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 4 Retro', 'price': '₹19,495', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Flight Sport', 'price': '₹9,295', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 11', 'price': '₹20,295', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Session SE', 'price': '₹6,695', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 5 Reps', 'price': '₹19,295', 'image': 'assets/images/J4.png', 'category': 'Men\'s Shoes'},
      ],
      'Women': [
        {'name': 'Air Jordan 1 Mid SE', 'price': '₹11,895', 'image': 'assets/images/J6.png', 'category': 'Women\'s Shoes'},
        {'name': 'Air Jordan 5 Grape', 'price': '₹19,795', 'image': 'assets/images/J6.png', 'category': 'Women\'s Shoes'},
        {'name': 'Jordan Flight Essentials', 'price': '₹8,995', 'image': 'assets/images/J6.png', 'category': 'Women\'s Shoes'},
        {'name': 'Air Jordan 1 Low', 'price': '₹9,995', 'image': 'assets/images/J6.png', 'category': 'Women\'s Shoes'},
      ],
      'Kids': [
        {'name': 'Jordan CMFT', 'price': '₹7,295', 'image': 'assets/images/J3.png', 'category': 'Kids\' Shoes'},
        {'name': 'Jordan Flight Kids', 'price': '₹6,495', 'image': 'assets/images/J3.png', 'category': 'Kids\' Shoes'},
        {'name': 'Air Jordan 1 Mid PS', 'price': '₹7,995', 'image': 'assets/images/J3.png', 'category': 'Kids\' Shoes'},
        {'name': 'Jordan Max Aura 5 Kids', 'price': '₹8,495', 'image': 'assets/images/J3.png', 'category': 'Kids\' Shoes'},
      ],
      'All Clothing': [
        {'name': 'Jordan Flight Jacket', 'price': '₹7,995', 'image': 'assets/images/JC1.png', 'category': 'Men\'s Jackets'},
        {'name': 'Jordan Dri-FIT Jersey', 'price': '₹3,995', 'image': 'assets/images/JC1.png', 'category': 'Men\'s Tops'},
        {'name': 'Jordan Essentials Hoodie', 'price': '₹5,995', 'image': 'assets/images/JC1.png', 'category': 'Men\'s Hoodies'},
        {'name': 'Jordan Flight Pants', 'price': '₹4,995', 'image': 'assets/images/JC1.png', 'category': 'Men\'s Pants'},
        {'name': 'Jordan Statement Shorts', 'price': '₹2,995', 'image': 'assets/images/JC1.png', 'category': 'Men\'s Shorts'},
        {'name': 'Jordan Brand Tee', 'price': '₹2,495', 'image': 'assets/images/JC1.png', 'category': 'Men\'s Tops'},
      ],
      'New Arrivals': [
        {'name': 'Air Jordan 1 Mid SE', 'price': '₹11,895', 'image': 'assets/images/J1.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Session SE', 'price': '₹6,695', 'image': 'assets/images/J2.png', 'category': 'Men\'s Shoes'},
        {'name': 'Air Jordan 11', 'price': '₹20,295', 'image': 'assets/images/J11.png', 'category': 'Men\'s Shoes'},
        {'name': 'Jordan Flight Jacket', 'price': '₹7,995', 'image': 'assets/images/JC1.png', 'category': 'Men\'s Jackets'},
      ],
    };

    if (categoryProducts.containsKey(widget.category)) {
      return categoryProducts[widget.category]!;
    }

    return [
      {'name': 'Jordan Product 1', 'price': '₹11,895', 'image': 'assets/images/J1.png', 'category': widget.category},
      {'name': 'Jordan Product 2', 'price': '₹9,295', 'image': 'assets/images/J2.png', 'category': widget.category},
      {'name': 'Jordan Product 3', 'price': '₹19,495', 'image': 'assets/images/J4.png', 'category': widget.category},
      {'name': 'Jordan Product 4', 'price': '₹7,295', 'image': 'assets/images/J3.png', 'category': widget.category},
      {'name': 'Jordan Product 5', 'price': '₹20,295', 'image': 'assets/images/J11.png', 'category': widget.category},
      {'name': 'Jordan Product 6', 'price': '₹19,295', 'image': 'assets/images/J6.png', 'category': widget.category},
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