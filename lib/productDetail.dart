import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import 'bagprovider.dart';

class ProductDetailPage extends StatefulWidget {
  final String image;
  final String name;
  final String type;
  final String price;
  final String? description;
  final List<String>? additionalImages;
  final bool isDarkTheme;
  final String? category;

  const ProductDetailPage({
    Key? key,
    required this.image,
    required this.name,
    required this.type,
    required this.price,
    this.description,
    this.additionalImages,
    this.isDarkTheme = false,
    this.category,
  }) : super(key: key);

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _currentImageIndex = 0;
  String? _selectedSize;
  bool _showAddedToBagAnimation = false;

  bool get _isApparel {
    final typeLC = widget.type.toLowerCase();
    final nameLC = widget.name.toLowerCase();

    return typeLC.contains('shirt') ||
        typeLC.contains('t-shirt') ||
        typeLC.contains('tee') ||
        typeLC.contains('hoodie') ||
        typeLC.contains('jacket') ||
        typeLC.contains('top') ||
        nameLC.contains('printed') ||
        nameLC.contains('pullover') ||
        nameLC.contains('full-zip') ||
        nameLC.contains('windrunner') ||
        nameLC.contains('fleece') ||
        widget.category == 'apparel';
  }

  List<String> get _sizes {
    if (_isApparel) {
      return ['S', 'M', 'L', 'XL', 'XXL'];
    } else {
      return ['UK 8', 'UK 9.5', 'UK 10', 'UK 10.5'];
    }
  }

  void _showAddedToBagOverlay() {
    setState(() {
      _showAddedToBagAnimation = true;
    });

    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        setState(() {
          _showAddedToBagAnimation = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final allImages = [widget.image, ...(widget.additionalImages ?? [])];
    final bgColor = widget.isDarkTheme ? Colors.black : Colors.white;
    final textColor = widget.isDarkTheme ? Colors.white : Colors.black;
    final greyText = widget.isDarkTheme ? Colors.grey[400] : Colors.grey[600];
    final cardBg = widget.isDarkTheme ? Colors.grey[900] : Colors.grey[100];
    final borderColor = widget.isDarkTheme ? Colors.grey[700] : Colors.grey[300];

    final bagProvider = Provider.of<BagProvider>(context, listen: false);
    final favourites = Provider.of<Favourites>(context);

    final product = {
      "image": widget.image,
      "name": widget.name,
      "type": widget.type,
      "price": widget.price,
    };

    final isFavorite = favourites.isFavourite(product);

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
          "${widget.name}",
          style: TextStyle(color: textColor),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: textColor),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 350,
                        color: cardBg,
                        child: Stack(
                          children: [
                            PageView.builder(
                              itemCount: allImages.length,
                              onPageChanged: (index) {
                                setState(() {
                                  _currentImageIndex = index;
                                });
                              },
                              itemBuilder: (context, index) {
                                return Image.asset(
                                  allImages[index],
                                  fit: BoxFit.contain,
                                );
                              },
                            ),
                            Positioned(
                              bottom: 16,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  allImages.length,
                                      (index) => Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 4),
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: _currentImageIndex == index
                                          ? textColor
                                          : greyText,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.name,
                                style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: textColor)),
                            const SizedBox(height: 4),
                            Text(widget.type,
                                style: TextStyle(fontSize: 16, color: greyText)),
                            const SizedBox(height: 16),
                            Text("MRP: ${widget.price}",
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: textColor)),
                            Text("Inclusive of All Taxes",
                                style: TextStyle(fontSize: 12, color: greyText)),
                            const SizedBox(height: 24),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Select Size",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: textColor)),
                                TextButton.icon(
                                  onPressed: () {},
                                  icon: Icon(Icons.straighten,
                                      size: 18, color: greyText),
                                  label: Text("Size Guide",
                                      style: TextStyle(color: greyText)),
                                )
                              ],
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _sizes.map((size) {
                                final isSelected = _selectedSize == size;
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedSize = size;
                                    });
                                  },
                                  child: Container(
                                    width: _isApparel ? 60 : 80,
                                    height: 45,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: isSelected
                                            ? textColor
                                            : borderColor!,
                                        width: isSelected ? 2 : 1,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                      color: isSelected && widget.isDarkTheme
                                          ? Colors.grey[800]
                                          : Colors.transparent,
                                    ),
                                    child: Center(
                                      child: Text(
                                        size,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                          color: textColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              widget.description ??
                                  "Upcoming/Brand New",
                              style: TextStyle(color: textColor),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: bgColor,
                  boxShadow: [
                    BoxShadow(
                      color: widget.isDarkTheme
                          ? Colors.white.withOpacity(0.1)
                          : Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                      onPressed: _selectedSize == null
                          ? null
                          : () {
                        final bagProduct = {
                          "name": widget.name,
                          "type": widget.type,
                          "price": widget.price,
                          "size": _selectedSize!,
                          "image": widget.image,
                          "color": "White/White/Sail/Black",
                          "quantity": 1,
                        };
                        bagProvider.addToBag(bagProduct);

                        _showAddedToBagOverlay();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        widget.isDarkTheme ? Colors.white : Colors.black,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25)),
                      ),
                      child: Text(
                        "Add to Bag",
                        style: TextStyle(
                          fontSize: 16,
                          color: widget.isDarkTheme ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    OutlinedButton.icon(
                      onPressed: () {
                        favourites.toggleFavourite(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                isFavorite
                                    ? "${widget.name} removed from favorites"
                                    : "${widget.name} added to favorites"
                            ),
                            duration: const Duration(seconds: 2),
                            backgroundColor: widget.isDarkTheme
                                ? Colors.grey[800]
                                : Colors.black,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.black : textColor,
                      ),
                      label: Text(
                        "Favourite",
                        style: TextStyle(color: textColor),
                      ),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        side: BorderSide(color: borderColor!),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (_showAddedToBagAnimation)
            Container(
              color: Colors.black.withOpacity(0.7),
              child: Center(
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 400),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: Opacity(
                        opacity: value,
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 50,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                "Added to Bag",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "(1 item added)",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}