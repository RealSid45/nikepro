import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';

import '../productDetail.dart';


class MenShop extends StatefulWidget {
  final bool isDarkTheme;

  MenShop({super.key, this.isDarkTheme = false});

  @override
  State<MenShop> createState() => _MenShopState();
}

class _MenShopState extends State<MenShop> {
  String? _expandedTile;

  void _navigateToCategory(String category, String image) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductListPage(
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
            padding: EdgeInsets.all(16),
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
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _HighlightCard(
                  image: "assets/images/NC1.png",
                  title: "Sneakers of the Week",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Sneakers of the Week", "assets/images/NC1.png"),
                ),
                SizedBox(width: 12),
                _HighlightCard(
                  image: "assets/images/NC2.png",
                  title: "Nike Holiday Collection",
                  isDark: widget.isDarkTheme,
                  onTap: () => _navigateToCategory("Nike Holiday Collection", "assets/images/NC2.png"),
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
            padding: EdgeInsets.all(16),
            child: Text(
              "Gift For Your Favourite Athletes",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _CategoryCard(
                  image: "assets/images/N7.png",
                  title: "Running",
                  color: Color(0xFF4A90E2),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Running", "assets/images/N7.png"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/N8.png",
                  title: "Training",
                  color: Color(0xFFE94B3C),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Training", "assets/images/N8.png"),
                ),
                SizedBox(width: 12),
                _CategoryCard(
                  image: "assets/images/N9.png",
                  title: "Football",
                  color: Color(0xFF5B9FD8),
                  textColor: textColor,
                  onTap: () => _navigateToCategory("Football", "assets/images/N9.png"),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),

          Column(
            children: [
              _ExpandableShopTile(
                title: "Shoes",
                image: "assets/images/N4.png",
                isExpanded: _expandedTile == "Shoes",
                onTap: () => _toggleTile("Shoes"),
                isDark: widget.isDarkTheme,
                subCategories: [
                  SubCategory(
                    name: "App Early Access",
                    onTap: () => _navigateToCategory("App Early Access", "assets/images/N4.png"),
                  ),
                  SubCategory(
                    name: "All Shoes",
                    onTap: () => _navigateToCategory("All Shoes", "assets/images/N4.png"),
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
                    onTap: () => _navigateToCategory("Lifestyle", "assets/images/N1.png"),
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
                    name: "Pants & Tights",
                    onTap: () => _navigateToCategory("Pants & Tights", "assets/images/NL2.png"),
                  ),
                  SubCategory(
                    name: "Shorts",
                    onTap: () => _navigateToCategory("Shorts", "assets/images/NL2.png"),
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
            padding: EdgeInsets.all(16),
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
            padding: EdgeInsets.symmetric(horizontal: 16),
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

  _ExpandableShopTile({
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
                  colors: [Colors.brown.shade800, Colors.transparent],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              padding: EdgeInsets.all(20),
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
                      padding: EdgeInsets.symmetric(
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

  _HighlightCard({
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

  _CategoryCard({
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

  _IconCard(this.image, this.title, {required this.onTap});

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

class ProductListPage extends StatefulWidget {
  final String category;
  final String headerImage;
  final bool isDarkTheme;

  ProductListPage({
    super.key,
    required this.category,
    required this.headerImage,
    this.isDarkTheme = false,
  });

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  List<Map<String, dynamic>> _getProductsForCategory() {
    final Map<String, List<Map<String, dynamic>>> categoryProducts = {
      'Air Force 1': [
        {
          'name': 'Nike Air Force 1 \'07',
          'price': '₹8,995',
          'image': 'assets/images/N1.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N11.png']
        },
      ],
      'Air Max': [
        {
          'name': 'Nike Air Max 270',
          'price': '₹13,995',
          'image': 'assets/images/N4.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Air Max 90',
          'price': '₹11,995',
          'image': 'assets/images/N1.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N2.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Air Max Plus',
          'price': '₹14,995',
          'image': 'assets/images/N2.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Air Max 97',
          'price': '₹15,995',
          'image': 'assets/images/N3.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Air Max 1',
          'price': '₹12,295',
          'image': 'assets/images/N4.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Air Max 2021',
          'price': '₹16,995',
          'image': 'assets/images/N1.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N2.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
      ],
      'Dunk': [
        {
          'name': 'Nike Dunk Low',
          'price': '₹9,695',
          'image': 'assets/images/N2.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Dunk High',
          'price': '₹10,295',
          'image': 'assets/images/N3.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Dunk Low Retro',
          'price': '₹8,995',
          'image': 'assets/images/N1.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N2.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Dunk SB',
          'price': '₹11,995',
          'image': 'assets/images/N4.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Dunk Low Premium',
          'price': '₹10,795',
          'image': 'assets/images/N2.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Dunk High Retro',
          'price': '₹9,895',
          'image': 'assets/images/N3.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N4.png']
        },
      ],
      'Running': [
        {
          'name': 'Nike Alphafly 3',
          'price': '₹ 22,795',
          'image': 'assets/images/NR1.png',
          'category': 'Running Shoes',
          'additionalImages': ['assets/images/NR11.png']
        },
        {
          'name': 'Nike Zoom',
          'price': '₹ 16,147',
          'image': 'assets/images/NR2.png',
          'category': 'Running Shoes',
          'additionalImages': ['assets/images/NR22.png']
        },
        {
          'name': 'Nike Vomero Plus',
          'price': '₹ 16,995',
          'image': 'assets/images/NR3.png',
          'category': 'Running Shoes',
          'additionalImages': ['assets/images/NR33.png']
        },
        {
          'name': 'Nike Downshifter 13',
          'price': '₹ 4,077',
          'image': 'assets/images/NR4.png',
          'category': 'Running Shoes',
          'additionalImages': ['assets/images/NR44.png']
        },
      ],
      'Training': [
        {
          'name': 'Nike Metcon 10',
          'price': '₹13,995',
          'image': 'assets/images/Metcon10.png',
          'category': 'Men\'s Workout Shoes (Stability)',
          'additionalImages': ['assets/images/M10_1.png', 'assets/images/M10_2.png', 'assets/images/M10_3.png']
        },
        {
          'name': 'Nike Free Metcon 6',
          'price': '₹10,795',
          'image': 'assets/images/FreeMetcon6.png',
          'category': 'Men\'s Workout Shoes (Flexibility)',
          'additionalImages': ['assets/images/FM6_1.png', 'assets/images/FM6_2.png', 'assets/images/FM6_3.png']
        },
        {
          'name': 'LeBron TR 1',
          'price': '₹11,895',
          'image': 'assets/images/LBJ_TR1.png',
          'category': 'Men\'s Workout Shoes',
          'additionalImages': ['assets/images/LBJ_T1.png', 'assets/images/LBJ_T2.png', 'assets/images/LBJ_T3.png']
        },
        {
          'name': 'Nike MC Trainer 3',
          'price': '₹5,695',
          'image': 'assets/images/MCTrainer3.png',
          'category': 'Men\'s Workout Shoes (Versatility)',
          'additionalImages': ['assets/images/MC3_1.png', 'assets/images/MC3_2.png', 'assets/images/MC3_3.png']
        }
      ],
      'Football': [
        {
          'name': 'Nike Mercurial Vapor',
          'price': '₹18,995',
          'image': 'assets/images/N9.png',
          'category': 'Football Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Phantom GT',
          'price': '₹17,995',
          'image': 'assets/images/N1.png',
          'category': 'Football Shoes',
          'additionalImages': ['assets/images/N2.png', 'assets/images/N3.png', 'assets/images/N9.png']
        },
        {
          'name': 'Nike Tiempo Legend',
          'price': '₹16,995',
          'image': 'assets/images/N2.png',
          'category': 'Football Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N9.png']
        },
        {
          'name': 'Nike Phantom Vision',
          'price': '₹19,995',
          'image': 'assets/images/N3.png',
          'category': 'Football Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N9.png']
        },
        {
          'name': 'Nike Premier III',
          'price': '₹8,995',
          'image': 'assets/images/N9.png',
          'category': 'Football Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Mercurial Superfly',
          'price': '₹22,995',
          'image': 'assets/images/N4.png',
          'category': 'Football Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N9.png']
        },
      ],
      'All Clothing': [
        {
          'name': 'Nike Dri-FIT T-Shirt',
          'price': '₹2,495',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Tops',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Sportswear Hoodie',
          'price': '₹4,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Hoodies',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Tech Fleece Joggers',
          'price': '₹5,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Pants',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Windrunner Jacket',
          'price': '₹6,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Jackets',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Pro Shorts',
          'price': '₹2,295',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Shorts',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike ACG Cargo Pants',
          'price': '₹7,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Pants',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
      ],
      'Tops & T-Shirts': [
        {
          'name': 'Nike Dri-FIT Legend Tee',
          'price': '₹2,495',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Tops',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Sportswear Essential Tee',
          'price': '₹1,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Tops',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Pro Top',
          'price': '₹2,795',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Tops',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Training Top',
          'price': '₹3,295',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Tops',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
      ],
      'Hoodies & Sweatshirts': [
        {
          'name': 'Nike Sportswear Club Hoodie',
          'price': '₹4,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Hoodies',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Tech Fleece Hoodie',
          'price': '₹6,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Hoodies',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Therma-FIT Hoodie',
          'price': '₹5,495',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Hoodies',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike ACG Hoodie',
          'price': '₹7,995',
          'image': 'assets/images/NL2.png',
          'category': 'Men\'s Hoodies',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
      ],
      'All Sale Items': [
        {
          'name': 'Nike Air Max 270 (Sale)',
          'price': '₹9,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Shoes',
          'originalPrice': '₹13,995',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Dunk Low (Sale)',
          'price': '₹6,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Shoes',
          'originalPrice': '₹9,695',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Hoodie (Sale)',
          'price': '₹2,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Hoodies',
          'originalPrice': '₹4,995',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Shorts (Sale)',
          'price': '₹1,495',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Shorts',
          'originalPrice': '₹2,495',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike React Infinity (Sale)',
          'price': '₹8,995',
          'image': 'assets/images/N6.png',
          'category': 'Running Shoes',
          'originalPrice': '₹12,795',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Jacket (Sale)',
          'price': '₹4,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Jackets',
          'originalPrice': '₹6,995',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
      ],
      'Shoes on Sale': [
        {
          'name': 'Nike Air Max 270 (Sale)',
          'price': '₹9,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Shoes',
          'originalPrice': '₹13,995',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Dunk Low (Sale)',
          'price': '₹6,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Shoes',
          'originalPrice': '₹9,695',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike React Infinity (Sale)',
          'price': '₹8,995',
          'image': 'assets/images/N6.png',
          'category': 'Running Shoes',
          'originalPrice': '₹12,795',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Air Force 1 (Sale)',
          'price': '₹6,495',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Shoes',
          'originalPrice': '₹8,995',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
      ],
      'Clothing on Sale': [
        {
          'name': 'Nike Hoodie (Sale)',
          'price': '₹2,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Hoodies',
          'originalPrice': '₹4,995',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Shorts (Sale)',
          'price': '₹1,495',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Shorts',
          'originalPrice': '₹2,495',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Jacket (Sale)',
          'price': '₹4,995',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Jackets',
          'originalPrice': '₹6,995',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike T-Shirt (Sale)',
          'price': '₹1,495',
          'image': 'assets/images/N6.png',
          'category': 'Men\'s Tops',
          'originalPrice': '₹2,495',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
      ],
      'Blazer': [
        {
          'name': 'Nike Blazer Mid \'77',
          'price': '₹8,295',
          'image': 'assets/images/N3.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Blazer Low',
          'price': '₹7,995',
          'image': 'assets/images/N3.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Blazer High',
          'price': '₹9,295',
          'image': 'assets/images/N3.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N4.png']
        },
        {
          'name': 'Nike Blazer Mid \'77 Vintage',
          'price': '₹8,795',
          'image': 'assets/images/N3.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N4.png']
        },
      ],
      'Air Jordan 1': [
        {
          'name': 'Air Jordan 1 Mid',
          'price': '₹11,995',
          'image': 'assets/images/N2.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Air Jordan 1 High',
          'price': '₹14,995',
          'image': 'assets/images/N2.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Air Jordan 1 Low',
          'price': '₹9,995',
          'image': 'assets/images/N2.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
        {
          'name': 'Air Jordan 1 Retro High OG',
          'price': '₹16,995',
          'image': 'assets/images/N2.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N3.png', 'assets/images/N4.png']
        },
      ],
      'Latest Sneakers': [
        {
          'name': 'Nike Air Max SYSTM',
          'price': '₹8,695',
          'image': 'assets/images/NC1.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike React Vision',
          'price': '₹11,995',
          'image': 'assets/images/NC1.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike ZoomX Invincible',
          'price': '₹16,995',
          'image': 'assets/images/NC1.png',
          'category': 'Running Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
        {
          'name': 'Nike Ispa Sense',
          'price': '₹12,495',
          'image': 'assets/images/NC1.png',
          'category': 'Men\'s Shoes',
          'additionalImages': ['assets/images/N1.png', 'assets/images/N2.png', 'assets/images/N3.png']
        },
      ],
      'Sneakers of the Week': [
        {
          'name': 'LeBron XXIII \'The Chosen One\' EP',
          'price': '₹18,395',
          'image': 'assets/images/SW1.png',
          'category': 'Men\'s Basketball Shoes',
          'additionalImages': ['assets/images/SW11.png']
        },
        {
          'name': 'Nike Air Max TL 2.5',
          'price': '₹16,995',
          'image': 'assets/images/SW2.png',
          'category': 'Men\'s Lifestyle Shoes',
          'additionalImages': ['assets/images/SW22.png']
        },
        {
          'name': 'KD18 "Slim Reaper" EP',
          'price': '₹14,995',
          'image': 'assets/images/SW3.png',
          'category': 'Men\'s Basketball Shoes',
          'additionalImages': ['assets/images/SW33.png']
        },
        {
          'name': 'Nike Shox Ride 2',
          'price': '₹15,995',
          'image': 'assets/images/SW4.png',
          'category': 'Men\'s Lifestyle Shoes',
          'additionalImages': ['assets/images/SW44.png']
        }
      ],
      'Nike Holiday Collection': [
        {
          'name': 'Nike Air Force 1 GORE-TEX®',
          'price': '₹14,995',
          'image': 'assets/images/HC1_converted.png',
          'category': 'Men\'s Shoes (Waterproof)',
          'additionalImages': ['assets/images/HC11_converted.png']
        },
        {
          'name': 'Nike Air Max TL 2.5',
          'price': '₹16,995',
          'image': 'assets/images/SW2.png',
          'category': 'Men\'s Lifestyle Shoes',
          'additionalImages': ['assets/images/SW22.png']
        },
        {
          'name': 'Nike Zoom Vomero 5 SE',
          'price': '₹14,995',
          'image': 'assets/images/HC3_converted.png',
          'category': 'Men\'s Lifestyle Shoes',
          'additionalImages': ['assets/images/HC33_converted.png']
        },
        {
          'name': 'Nike C1TY Premium CORDURA®',
          'price': '₹9,695',
          'image': 'assets/images/HC4_converted.png',
          'category': 'Men\'s Shoes (Durable)',
          'additionalImages': ['assets/images/HC44_converted.png']
        }
      ],
    };

    if (categoryProducts.containsKey(widget.category)) {
      return categoryProducts[widget.category]!;
    }

    return [
      {
        'name': 'Nike Product 1',
        'price': '₹8,995',
        'image': 'assets/images/N1.png',
        'category': widget.category,
        'additionalImages': ['assets/images/N2.png']
      },
      {
        'name': 'Nike Product 2',
        'price': '₹9,695',
        'image': 'assets/images/N2.png',
        'category': widget.category,
        'additionalImages': ['assets/images/N1.png']
      },
      {
        'name': 'Nike Product 3',
        'price': '₹10,295',
        'image': 'assets/images/N3.png',
        'category': widget.category,
        'additionalImages': ['assets/images/N1.png']
      },
      {
        'name': 'Nike Product 4',
        'price': '₹11,895',
        'image': 'assets/images/N4.png',
        'category': widget.category,
        'additionalImages': ['assets/images/N1.png']
      },
      {
        'name': 'Nike Product 5',
        'price': '₹12,795',
        'image': 'assets/images/N7.png',
        'category': widget.category,
        'additionalImages': ['assets/images/N1.png']
      },
      {
        'name': 'Nike Product 6',
        'price': '₹13,995',
        'image': 'assets/images/N8.png',
        'category': widget.category,
        'additionalImages': ['assets/images/N1.png']
      },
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
                padding: EdgeInsets.all(20),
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
              padding: EdgeInsets.symmetric(horizontal: 16),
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
              padding: EdgeInsets.all(16),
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
                    additionalImages: List<String>.from(product['additionalImages'] ?? []),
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
  final List<String> additionalImages;

  ProductCard({
    Key? key,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.originalPrice,
    required this.isDark,
    required this.cardColor,
    required this.textColor,
    this.additionalImages = const [],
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
              additionalImages: additionalImages,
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
                  color: Colors.grey,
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
                              duration: Duration(seconds: 2),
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
              padding: EdgeInsets.all(12),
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