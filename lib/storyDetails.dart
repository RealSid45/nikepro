import 'package:flutter/material.dart';

class StoryDetailPage extends StatefulWidget {
  final String title;
  final String category;
  final List<String> images;
  final List<String> textContent;
  final bool isDarkTheme;

  StoryDetailPage({
    Key? key,
    required this.title,
    required this.category,
    required this.images,
    required this.textContent,
    this.isDarkTheme = false,
  }) : super(key: key);

  @override
  State<StoryDetailPage> createState() => _StoryDetailPageState();
}

class _StoryDetailPageState extends State<StoryDetailPage> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkTheme ? Colors.black : Colors.white;
    final textColor = widget.isDarkTheme ? Colors.white : Colors.black;
    final greyText = widget.isDarkTheme ? Colors.grey[400] : Colors.grey[600];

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
          "Discover",
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: textColor),
            onPressed: () {
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.images.isNotEmpty)
              Container(
                width: double.infinity,
                height: 280,
                color: Colors.grey[300],
                child: Image.asset(
                  widget.images[0],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: Center(
                        child: Icon(Icons.image, size: 50, color: Colors.grey[600]),
                      ),
                    );
                  },
                ),
              ),

            Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.category,
                    style: TextStyle(
                      fontSize: 13,
                      color: greyText,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),

            ...widget.textContent.asMap().entries.map((entry) {
              int index = entry.key;
              String text = entry.value;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Text(
                      text,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.7,
                        color: textColor,
                        letterSpacing: 0.1,
                      ),
                    ),
                  ),
                  if (index == 1 && widget.images.length > 1)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Container(
                        width: double.infinity,
                        height: 320,
                        color: Colors.grey[300],
                        child: Image.asset(
                          widget.images[1],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: Center(
                                child: Icon(Icons.image,
                                    size: 50, color: Colors.grey[600]),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                  if (index == 4 && widget.images.length > 2)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Container(
                        width: double.infinity,
                        height: 320,
                        color: Colors.grey[300],
                        child: Image.asset(
                          widget.images[2],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: Center(
                                child: Icon(Icons.image,
                                    size: 50, color: Colors.grey[600]),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              );
            }).toList(),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  widget.isDarkTheme ? Colors.white : Colors.black,
                  minimumSize: Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Shop Now",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: widget.isDarkTheme ? Colors.black : Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),

            Center(
              child: Column(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/NikeO.jpg",),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Thanks for being with us.",
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 60),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
