import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nikepro/Mbappe.dart';
import 'package:nikepro/Sneakers.dart';
import 'package:nikepro/Upcoming.dart';
import 'package:nikepro/bestsellers.dart';
import 'package:nikepro/lastbutton.dart';
import 'package:nikepro/productDetail.dart';
import 'package:nikepro/profile.dart';
import 'package:nikepro/tatum.dart';
import 'package:nikepro/stories.dart';
import 'package:nikepro/storyDetails.dart';
import 'package:nikepro/the%20fav.dart';
import 'package:nikepro/viewMore1.dart';
import 'package:nikepro/viewMore2.dart';
import 'package:nikepro/shop_tabs/men_shop.dart';
import 'package:nikepro/shop_tabs/women_shop.dart';
import 'package:nikepro/shop_tabs/kids_shop.dart';
import 'package:nikepro/shop_tabs/jordan_streetwear.dart';
import 'package:nikepro/shop_tabs/jordan_sport.dart';
import 'bag.dart';

class DashboardPage extends StatefulWidget {
  DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool showJordan = false;
  int selectedIndex = 1;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    Color bgColor = (selectedIndex == 0 || selectedIndex == 1)
        ? (showJordan ? Colors.black : Colors.white)
        : (showJordan ? Colors.grey.shade900 : Colors.white);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: bgColor,
      appBar: (selectedIndex == 0 || selectedIndex == 1)
          ? AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        automaticallyImplyLeading: false,
        titleSpacing: 12,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            NikeJordanSwitch(
              isJordanSelected: showJordan,
              onChanged: (val) => setState(() => showJordan = val),
            ),
            SizedBox(width: 12),
            Flexible(
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 300),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Text(
                  selectedIndex == 1 && showJordan
                      ? "Shop Jordan"
                      : selectedIndex == 1 && !showJordan
                      ? "Shop"
                      : "",
                  key: ValueKey<bool>(showJordan),
                  style: TextStyle(
                    color: showJordan ? Colors.white : Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.search,
              color: showJordan ? Colors.white : Colors.black,
              size: 28,
            ),
            onPressed: () {
              _scaffoldKey.currentState?.openEndDrawer();
            },
          ),
        ],
      )
          : null,
      endDrawer: SearchDrawer(isDarkTheme: showJordan),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          showJordan ? JordanHomePage() : NikeHomePage(),
          showJordan ? JordanShopPage() : NikeShopPage(),
          Fav(),
          BagPage(),
          Profile(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) => setState(() => selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: showJordan ? Colors.white : Colors.black,
        unselectedItemColor: showJordan
            ? Colors.grey.shade500
            : Colors.grey.shade600,
        backgroundColor: showJordan ? Colors.black : Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Shop"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Bag"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class NikeJordanSwitch extends StatefulWidget {
  final bool isJordanSelected;
  final ValueChanged<bool> onChanged;

  NikeJordanSwitch({
    Key? key,
    required this.isJordanSelected,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<NikeJordanSwitch> createState() => _NikeJordanSwitchState();
}

class _NikeJordanSwitchState extends State<NikeJordanSwitch> {
  @override
  Widget build(BuildContext context) {
    final bool isDark = widget.isJordanSelected;

    return GestureDetector(
      onTap: () => widget.onChanged(!widget.isJordanSelected),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        width: 80,
        height: 36,

        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey.shade800 : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedAlign(
              duration: Duration(milliseconds: 250),
              alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
              child: AnimatedContainer(
                duration: Duration(milliseconds: 250),
                width: 36,
                height: 28,
                decoration: BoxDecoration(
                  color: isDark ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: isDark
                          ? Colors.white.withOpacity(0.08)
                          : Colors.black.withOpacity(0.1),
                      blurRadius: 3,
                      offset: Offset(0, 1.5),
                    ),
                  ],
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(4.0,0,0,0),
                  child: Image.asset(
                    'assets/images/Nike.png',
                    height: 30,
                    width: 30,
                    color: isDark ? Colors.grey.shade500 : Colors.black,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(0,0,6.0,0),
                  child: Image.asset(
                    'assets/images/Jordan.png',
                    height: 20,
                    width: 20,
                    color: isDark ? Colors.white : Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class NikeHomePage extends StatefulWidget {
  NikeHomePage({Key? key}) : super(key: key);

  @override
  State<NikeHomePage> createState() => _NikeHomePageState();
}

class _NikeHomePageState extends State<NikeHomePage> {
  final List<Map<String, dynamic>> dashboardStories =[
    {
      "image": "assets/images/H1.png",
      "category": "From the archives",
      "title": "The origins of the Air Force 1",
      "images": [
        "assets/images/H1.png",
        "assets/images/NA2.jpeg",
        "assets/images/NA1.jpeg",
      ],
      "content": [
        "Expanding on collector-fuelled enthusiasm, Nike collaborated with artists and fashion-forward thinkers to deliver new collections with everything from laser etching to crocodile-skin finishes.",
        "The AF-1s are by far Nike's best-selling shoe, and it's where sport and street culture became intertwined. Ballers and non-ballers alike all wanted a piece of the action.",
        "In 1985, the shoe began to cross over into lifestyle wear as well. Beginning in late 1985, the Air Force 1 (along with the Cortez) was sold in limited quantities in the \"Shoe of the Month\" programme, in which a handful of stores sold a limited supply of colourways and sold out of them almost instantly.",
        "These retailers were thoughtfully selected and added street credibility to the shoes and the brand. Typically, the Shoe of the Month Club offered a high-top design for winter and a low-top when the weather warmed up.",
        "So, even though the AF-1 barely changed throughout the '80s and '90s, how did it stay so squarely in the public eye? The answer: impactful marketing and an even better product.",
        "Aside from a smattering of original ads introducing the shoe, Nike let the streets do the talking. When the AF-1 was released, basketball shoes had begun to lose their sheen. Players were accustomed to wearing three, four, maybe even five pairs of shoes to help soften the blow of landing on concrete.",
        "To create a more supportive shoe, Air Force 1 designer Bruce Kilgore took inspiration from a Nike hiking boot called the Approach. Because hiking involves strenuous terrain and stability, the Approach had a turned-back heel, helping the foot load and stabilise before landing.",
        "Upon the AF-1's release in late October 1982, Nike announced that the shoe cushioned shock 30 percent better and were 20 percent more resilient than a standard shoe. Once players took them to the court, they fell in love.",
      ],
    },
    {
      "image": "assets/images/H2.png",
      "category": "Buying guide",
      "title": "How to choose the best Nike football boots for kids",
      "images": [
        "assets/images/H2.png",
        "assets/images/NF1.png",
        "assets/images/NF2.png",
      ],
      "content": [
        "Choosing the right football boots for your young athlete can make all the difference in their performance and comfort on the pitch. With so many options available, it's important to understand what features matter most.",
        "First, consider the playing surface. Firm ground (FG) boots are designed for natural grass pitches, while artificial ground (AG) boots work better on synthetic surfaces. Multi-ground (MG) boots offer versatility for both.",
        "The fit is crucial for young players. Their feet are still growing, so you'll want boots that provide a snug fit without being too tight. Always leave about a thumb's width of space at the toe to allow for growth.",
        "Material matters too. Synthetic materials are often more affordable and easier to maintain, while leather boots offer superior touch and comfort but require more care.",
        "For young players just starting out, we recommend boots with a slightly wider fit and good ankle support. As they develop their skills, they can transition to more specialized boots.",
        "Don't forget about style! Kids are more likely to wear boots they think look cool. Nike offers a wide range of colourways and designs that appeal to young footballers.",
      ],
    },
    {
      "image": "assets/images/H3.png",
      "category": "From the archives",
      "title": "The origins of the Dunk",
      "images": [
        "assets/images/H3.png",
        "assets/images/ND1.png",
        "assets/images/NS2.jpg",
      ],
      "content": [
        "The Nike Dunk was born in 1985 as a basketball shoe designed to dominate the college hardwood. It was part of Nike's 'College Colors' program, which offered the shoe in the colourways of top NCAA basketball teams.",
        "The Dunk featured a low-profile design compared to other basketball shoes of its era, giving players better court feel and mobility. Its padded collar and grippy sole made it an instant hit with college players.",
        "What Nike didn't anticipate was how the Dunk would transcend basketball. By the late '90s and early 2000s, skateboarding culture had adopted the shoe, appreciating its flat sole and durable construction.",
        "The Nike SB Dunk was launched in 2002, specifically designed for skateboarding with enhanced padding, zoom air cushioning, and a redesigned tongue. This marked the beginning of the Dunk's second life.",
        "Limited edition collaborations with artists, designers, and skate shops turned the Dunk into one of the most collectible sneakers in history. Some releases became so coveted they sold for thousands of dollars.",
        "Today, the Dunk sits at the intersection of sport, street culture, and high fashion. It's a testament to how a well-designed shoe can evolve beyond its original purpose and become a cultural icon.",
      ],
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning Sidharth",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text("Top picks for you", style: TextStyle(fontSize: 20)),
              subtitle: Text(
                "Recommended Products",
                style: TextStyle(color: Colors.grey),
              ),
              trailing: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return Viewmore1();
                      },
                    ),
                  );
                },
                child: Text("View All"),
              ),
            ),
            SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _ProductCard(
                    image: "assets/images/N1.png",
                    name: "Nike Air Force 1 '07",
                    type: "Men's Shoes",
                    price: "₹ 10,500",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            image: "assets/images/N1.png",
                            name: "Nike Air Force 1 '07",
                            type: "Men's Shoes",
                            price: "₹ 10,500",
                            description:
                            "Comfortable, durable and timeless—it's number one for a reason. The classic '80s construction is paired with premium materials for style that lasts both on court or on the go.",
                            additionalImages: ["assets/images/N11.png"],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 12),
                  _ProductCard(
                    image: "assets/images/N2.png",
                    name: "Nike Dunk Low Retro",
                    type: "Men's Shoes",
                    price: "₹ 8,295",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            image: "assets/images/N2.png",
                            name: "Nike Dunk Low Retro",
                            type: "Men's Shoes",
                            price: "₹ 8,295",
                            description:
                            "Created for the hardwood but taken to the streets, this '80s basketball icon returns with classic details and throwback hoops flair.",
                            additionalImages: ["assets/images/N22.png"],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 12),
                  _ProductCard(
                    image: "assets/images/N3.png",
                    name: "Nike White Blazer",
                    type: "Men's Shoes",
                    price: "₹ 7,195",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            image: "assets/images/N3.png",
                            name: "Nike White Blazer",
                            type: "Men's Shoes",
                            price: "₹ 7,195",
                            description:
                            "The Nike Blazer Mid brings a classic look inspired by '70s basketball to the streets with a suede upper and vintage style.",
                            additionalImages: ["assets/images/N33.png"],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 12),
                  _ProductCard(
                    image: "assets/images/N4.png",
                    name: "Nike Air Max 90",
                    type: "Men's Shoes",
                    price: "₹ 9,995",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            image: "assets/images/N4.png",
                            name: "Nike Air Max 90",
                            type: "Men's Shoes",
                            price: "₹ 9,995",
                            description:
                            "Nothing as fly, nothing as comfortable, nothing as proven. The Air Max 90 stays true to its OG running roots with the iconic Waffle sole and stitched overlays.",
                            additionalImages: ["assets/images/N44.png"],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 12),
                  _ProductCard(
                    image: "assets/images/N5.png",
                    name: "Nike Air Max 1",
                    type: "Men's Shoes",
                    price: "₹ 15,760",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            image: "assets/images/N5.png",
                            name: "Nike Air Max 1",
                            type: "Men's Shoes",
                            price: "₹ 15,760",
                            description:
                            "Meet the leader of the pack. Walking on Air changed the game, and the Air Max 1 continues to revolutionize sneaker culture with classic details and innovative cushioning.",
                            additionalImages: ["assets/images/N55.png"],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 12),
                  _ProductCard(
                    image: "assets/images/N6.png",
                    name: "Nike Cortez Basic",
                    type: "Men's Shoes",
                    price: "₹ 9,995",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            image: "assets/images/N66.png",
                            name: "Nike Cortez Basic",
                            type: "Men's Shoes",
                            price: "₹ 9,995",
                            description:
                            "The Nike Cortez brings retro running style to your daily rotation. A lightweight foam midsole teams up with the iconic herringbone-patterned outsole for comfortable traction.",
                            additionalImages: ["assets/images/N6.png"],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            SizedBox(height: 140, child: _PromoCarousel()),
            SizedBox(height: 24),
            Text("New From Nike", style: TextStyle(fontSize: 24)),
            SizedBox(height: 16),
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 500,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: AssetImage("assets/images/NS1.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 2,
                      right: 120,
                      left: 120,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                            return Sneakers();
                          }));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                        ),
                        child: Text(
                          "Shop",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 500,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: AssetImage("assets/images/NS2.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 30,
                      right: 120,
                      left: 120,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                            return Upcoming();
                          }));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                        ),
                        child: Text(
                          "View",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    "Because you like",
                    style: TextStyle(fontSize: 20),
                  ),
                  subtitle: Text(
                    "Football",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _ProductCard(
                        image: "assets/images/NF1.png",
                        name: "Nike Tiempo Legend",
                        type: "Turf Football",
                        price: "₹ 4,747",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NF1.png",
                                name: "Nike Tiempo Legend 10 Club FG",
                                type: "Turf Football",
                                price: "₹ 4,747",
                                description:
                                "Classic heritage meets modern innovation. Built for players who value comfort, touch, and control — Tiempo Legend 10 lets you dictate the game with confidence and class.",
                                additionalImages: ["assets/images/NF11.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NF2.png",
                        name: "Nike Phantom GX 2",
                        type: "Men's Football",
                        price: "₹ 5,217",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NF2.png",
                                name: "Nike Phantom GX 2 Club FG/MG",
                                type: "Men's Football",
                                price: "₹ 5,217",
                                description:
                                "Designed for playmakers who thrive on precision. The Phantom GX 2 offers superior ball control, dynamic traction, and unmatched comfort — every touch, every pass, perfectly measured.",
                                additionalImages: ["assets/images/NF22.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NF3.png",
                        name: "Nike Phantom 6",
                        type: "Men's Football",
                        price: "₹ 8,547",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NF3.png",
                                name: "Nike Phantom 6 High Academy MG",
                                type: "Men's Football",
                                price: "₹ 8,547",
                                description:
                                "Dominate every move with power and precision. The Phantom 6 High Academy gives you supportive lockdown, creative flexibility, and a responsive feel to master every moment on the pitch.",
                                additionalImages: ["assets/images/NF33.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NF4.png",
                        name: "Nike Mercurial ",
                        type: "Mbappe Edition",
                        price: "₹ 8,547",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NF4.png",
                                name: "Nike Mercurial Superfly 10 Academy FG",
                                type: "Mbappe Edition",
                                price: "₹ 8,547",
                                description:
                                "When speed is your weapon, every millisecond counts. The Mercurial Superfly 10 Academy delivers explosive acceleration, lightweight design, and total grip to leave defenders in your wake.",
                                additionalImages: ["assets/images/NF44.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NF5.png",
                        name: "Nike Zoom",
                        type: "Turf Football",
                        price: "₹ 22,995",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NF5.png",
                                name: "Nike Zoom Mercurial Superfly 9 Elite FG",
                                type: "Turf Football",
                                price: "₹ 22,995",
                                description:
                                "Engineered for elite performance and pure pace. The Zoom Mercurial Superfly 9 Elite combines precision touch and unmatched responsiveness — built for players who define the future of fast.",
                                additionalImages: ["assets/images/NF55.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NF6.png",
                        name: "Nike Mercurial",
                        type: "Turf Football",
                        price: "₹ 23,837",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NF6.png",
                                name: "Nike Mercurial Superfly 10 Elite AS FG",
                                type: "Turf Football",
                                price: "₹ 23,837",
                                description:
                                "Step into the next generation of speed. With advanced traction, adaptive fit, and all-surface control, the Mercurial Superfly 10 Elite AS is crafted for unstoppable players chasing greatness.",
                                additionalImages: ["assets/images/NF66.png"],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32,),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(18)
                  ),
                  padding: EdgeInsets.all(8),
                  width: double.maxFinite,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: Text("Stories for you",style: TextStyle(color: Colors.white,fontSize: 20),),
                        trailing: TextButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                            return Stories();
                          }));
                        }, child: Text("View All",style: TextStyle(color: Colors.grey),)),
                      ),
                      InkWell(
                        onTap: () {
                          final story = dashboardStories[0];
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StoryDetailPage(
                                title: story["title"],
                                category: story["category"],
                                images: story["images"],
                                textContent: story["content"],
                                isDarkTheme: false,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          children: [
                            Container(
                              height: 250,
                              width: 350,
                              margin: EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(dashboardStories[0]["image"])),
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            ListTile(
                              title: Text(dashboardStories[0]["category"],
                                  style: TextStyle(color: Colors.grey, fontSize: 14)),
                              subtitle: Text(dashboardStories[0]["title"],
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8),

                      InkWell(
                        onTap: () {
                          final story = dashboardStories[1];
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StoryDetailPage(
                                title: story["title"],
                                category: story["category"],
                                images: story["images"],
                                textContent: story["content"],
                                isDarkTheme: false,
                              ),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            SizedBox(width: 8),
                            Container(
                              height: 100,
                              width: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(dashboardStories[1]["image"])),
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(dashboardStories[1]["category"],
                                      style: TextStyle(color: Colors.grey, fontSize: 14)),
                                  SizedBox(height: 4),
                                  Text(dashboardStories[1]["title"],
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold),
                                      maxLines: 3),
                                ],
                              ),
                            ),
                            SizedBox(width: 8),
                          ],
                        ),
                      ),
                      SizedBox(height: 8),

                      InkWell(
                        onTap: () {
                          final story = dashboardStories[2];
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StoryDetailPage(
                                title: story["title"],
                                category: story["category"],
                                images: story["images"],
                                textContent: story["content"],
                                isDarkTheme: false,
                              ),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            SizedBox(width: 8),
                            Container(
                              height: 100,
                              width: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(dashboardStories[2]["image"])),
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(dashboardStories[2]["category"],
                                      style: TextStyle(color: Colors.grey, fontSize: 14)),
                                  SizedBox(height: 4),
                                  Text(dashboardStories[2]["title"],
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold),
                                      maxLines: 3),
                                ],
                              ),
                            ),
                            SizedBox(width: 8),
                          ],
                        ),
                      ),
                      SizedBox(height: 24,),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                              return Stories();
                            }));
                          },
                          child: Text(
                            "View All",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(color: Colors.white, width: 1),
                            backgroundColor: Colors.black,
                            minimumSize: Size(350, 50)
                          ),
                        ),
                      ),
                      SizedBox(height: 24,),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    "Because you like",
                    style: TextStyle(fontSize: 20),
                  ),
                  subtitle: Text(
                    "Running",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _ProductCard(
                        image: "assets/images/NR1.png",
                        name: "Nike Alphafly 3",
                        type: "Premium Running",
                        price: "₹ 22,795",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NR1.png",
                                name: "Nike Alphafly 3",
                                type: "Premium Running",
                                price: "₹ 22,795",
                                description:
                                "Step into elite performance with the Alphafly 3 — the lightest ever in its line. It features a wider carbon-fibre plate for increased stability, a full-length ZoomX foam midsole for seamless transitions and exceptional energy return, and a new AtomKnit upper for multi-directional containment and breathability.",
                                additionalImages: ["assets/images/NR11.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NR2.png",
                        name: "Nike Zoom",
                        type: "Men's Running",
                        price: "₹ 16,147",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NR2.png",
                                name: "Nike Zoom Fly 6 'Eliud Kipchoge'",
                                type: "Men's Running",
                                price: "₹ 16,147",
                                description:
                                "The Zoom Fly 6 is tuned for everyday training and speed sessions alike. It pairs a responsive ZoomX foam midsole with a carbon-fibre Flyplate to propel you forward, while being lighter than its predecessor.",
                                additionalImages: ["assets/images/NR22.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NR3.png",
                        name: "Nike Vomero Plus",
                        type: "Men's Running",
                        price: "₹ 16,995",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NR3.png",
                                name: "Nike Vomero Plus",
                                type: "Men's Running",
                                price: "₹ 16,995",
                                description:
                                "The Vomero Plus is built for maximal comfort and cushioning on the road. With one of Nike’s softest rides, it soaks up impact and keeps your legs feeling fresh across long runs.",
                                additionalImages: ["assets/images/NR33.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NR4.png",
                        name: "Nike Downshifter 13 ",
                        type: "Running Shoes",
                        price: "₹ 4,077",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NR4.png",
                                name: "Nike Downshifter 13",
                                type: "Running Shoes",
                                price: "₹ 4,077",
                                description:
                                "The Downshifter 13 offers a breathable mesh upper and an updated internal fit band that helps deliver a secure, comfortable ride. Whether you’re just getting into running or mixing in casual workouts, it gets you started without overspending.",
                                additionalImages: ["assets/images/NR44.png"],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    "Because you like",
                    style: TextStyle(fontSize: 20),
                  ),
                  subtitle: Text(
                    "Lifestyle",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _ProductCard(
                        image: "assets/images/NL1.png",
                        name: "Nike Court ",
                        type: "Lifestyle",
                        price: "₹ 4,995",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NL1.png",
                                name: "Nike Court Vision Low Next Nature Shoes",
                                type: "Lifestyle",
                                price: "₹ ₹ 4,995",
                                description:
                                "A classic basketball-inspired silhouette re-imagined for everyday wear. The “Next Nature” version uses at least 20% recycled materials by weight, delivering that timeless court look while staying mindful of the planet. With crisp leather-look finishes, clean lines and cushioned insole, it pairs effortlessly with jeans or joggers for urban style.",
                                additionalImages: ["assets/images/NL11.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NL2.png",
                        name: "Nike Printed",
                        type: "Men's Sport",
                        price: "₹ 1,295",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NL2.png",
                                name: "Nike Printed Men Round Neck T‑Shirt",
                                type: "Men's Sport",
                                price: "₹ 1,295",
                                description:
                                "A soft cotton-blend tee featuring bold graphic branding across the chest—an easy go-to for your casual wardrobe. The relaxed fit and comfortable round neckline make it ideal for everyday wear, whether you're heading out for coffee or just lounging. Style it with your favourite sneakers and finish the look",
                                additionalImages: ["assets/images/NL22.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NL3.png",
                        name: "Men's Full-Zip",
                        type: "Nike Tech",
                        price: "₹ 6 995",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NL3.png",
                                name: "Men's Full-Zip Windrunner Hoodie",
                                type: "Nike Tech",
                                price: "₹ 6 995",
                                description:
                                "A technical-inspired outer layer designed for transitional weather and active outings. With full-zip convenience, wind-resistant fabric panels, adjustable hood and zip pockets, this Windrunner hoodie blends style with function. Whether you’re heading out at dawn or layering up for city nights, this piece stands out.",
                                additionalImages: ["assets/images/NL33.png"],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 12),
                      _ProductCard(
                        image: "assets/images/NL4.png",
                        name: "Men's Pullover",
                        type: "Nike Club",
                        price: "₹ 3,495",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                image: "assets/images/NL4.png",
                                name: "Men's Pullover Fleece Hoodie",
                                type: "Nike Club",
                                price: "₹ 3,495",
                                description:
                                "A dependable hoodie that brings together comfort and signature Nike styling. Made with mid-weight fleece, ribbed cuffs and a roomy kangaroo pocket, it's perfect for layering in cooler weather. The prominent Swoosh logo adds a simple, striking detail—ideal for streets, gym runs, or just around town.",
                                additionalImages: ["assets/images/NL44.png"],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32),
                Row(
                  children: [
                    Text("More From Nike", style: TextStyle(fontSize: 24)),
                  ],
                ),
                SizedBox(height: 16),
                Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 500,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage("assets/images/NS3.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                            right: 30,
                            child: Text("BEST SELLERS",style:GoogleFonts.anton(textStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 40,color: Colors.white),),)),
                        Positioned(
                          top:60,
                          right: 30,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                                return Bestsellers();
                              }));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                            ),
                            child: Text(
                              "View",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 500,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage("assets/images/NS4.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 30,
                          left: 25,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Kylian Mbappé Mercurial\nSuperfly",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),),
                              Text("GIVE 'EM NIGHTMARES",style: GoogleFonts.anton(textStyle: TextStyle(fontSize: 40,color: Colors.white)),),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                                    return Mbappe();
                                  }));
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                ),
                                child: Text(
                                  "Explore",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
                ),
                SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                      return Lastbutton();
                    }));
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: StadiumBorder(),
                    minimumSize: Size(350, 50),
                    side: BorderSide(color: Colors.black, width: 1),
                  ),
                  child: Text(
                    "View More",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                SizedBox(height: 24),
                Center(
                  child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/NikeB.png"),
                      ),
                    ),
                  ),
                ),
                Text("Thanks for being with us."),
              ],
            ),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final String type;
  final String price;
  final VoidCallback onTap;

  _ProductCard({
    required this.image,
    required this.name,
    required this.type,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(type, style: TextStyle(fontSize: 16, color: Colors.grey)),
          Text(price, style: TextStyle(fontSize: 16, color: Colors.black)),
        ],
      ),
    );
  }
}

class NikeShopPage extends StatefulWidget {
  NikeShopPage({Key? key}) : super(key: key);

  @override
  State<NikeShopPage> createState() => _NikeShopPageState();
}

class _NikeShopPageState extends State<NikeShopPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey[600],
            labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            unselectedLabelStyle: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.normal,
            ),
            indicatorColor: Colors.black,
            indicatorWeight: 3,
            tabs: [
              Tab(text: "Men"),
              Tab(text: "Women"),
              Tab(text: "Kids"),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              MenShop(isDarkTheme: false),
              WomenShop(isDarkTheme: false),
              KidsShop(isDarkTheme: false),
            ],
          ),
        ),
      ],
    );
  }
}

class JordanHomePage extends StatefulWidget {
  JordanHomePage({Key? key}) : super(key: key);

  @override
  State<JordanHomePage> createState() => _JordanHomePageState();
}

class _JordanHomePageState extends State<JordanHomePage> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          "Welcome Sidharth",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            "Jordan must-haves for you",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          trailing: TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) {
                    return Viewmore2();
                  },
                ),
              );
            },
            child: Text("View All"),
          ),
        ),
        SizedBox(height: 24),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _ProductCard1(
                image: "assets/images/J1.png",
                name: "Air Jordan 1",
                type: "Men's Shoes",
                price: "₹16,995",
                textColor: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        image: "assets/images/J1.png",
                        name: "Air Jordan 1",
                        type: "Men's Shoes",
                        price: "₹ 16,995",
                        description:
                        "The Air Jordan 1 is a legend reimagined. This iconic silhouette brings together classic design elements with premium materials for a timeless look that never goes out of style.",
                        additionalImages: ["assets/images/J1A.png"],
                        isDarkTheme: true,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(width: 12),
              _ProductCard1(
                image: "assets/images/J2.png",
                name: "Air Jordan 4",
                type: "Men's Shoes",
                price: "₹19,495",
                textColor: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        image: "assets/images/J2.png",
                        name: "Air Jordan 4",
                        type: "Men's Shoes",
                        price: "₹ 19,495",
                        description:
                        "The Air Jordan 4 revolutionized sneaker design with its unique mesh panels, visible Air cushioning, and iconic wing eyelets. A true classic reimagined for today.",
                        additionalImages: ["assets/images/J4A.png"],
                        isDarkTheme: true,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(width: 12),
              _ProductCard1(
                image: "assets/images/J11.png",
                name: "Air Jordan 11",
                type: "Men's Shoes",
                price: "₹20,295",
                textColor: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        image: "assets/images/J11.png",
                        name: "Air Jordan 11",
                        type: "Men's Shoes",
                        price: "₹ 20,295",
                        description:
                        "The Air Jordan 11 changed the game with its patent leather mudguard and full-length Air cushioning. Experience the shoe that redefined basketball footwear.",
                        additionalImages: ["assets/images/J11A.png"],
                        isDarkTheme: true,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(width: 12),
              _ProductCard1(
                image: "assets/images/J4.png",
                name: "Air Jordan 5",
                type: "Men's Shoes",
                price: "₹16,595",
                textColor: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        image: "assets/images/J4.png",
                        name: "Air Jordan 5",
                        type: "Men's Shoes",
                        price: "₹ 16,595",
                        description:
                        "Inspired by WWII fighter planes, the Air Jordan 5 features reflective tongue, fighter plane-inspired design elements, and visible Air cushioning for ultimate performance.",
                        additionalImages: ["assets/images/J5A.png"],
                        isDarkTheme: true,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(width: 12),
              _ProductCard1(
                image: "assets/images/J6.png",
                name: "Air Jordan 6",
                type: "Men's Shoes",
                price: "₹18,395",
                textColor: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        image: "assets/images/J6.png",
                        name: "Air Jordan 6",
                        type: "Men's Shoes",
                        price: "₹ 18,395",
                        description:
                        "The Air Jordan 6 brought Michael Jordan his first championship. With its distinctive spoiler design and premium construction, it remains an icon of basketball culture.",
                        additionalImages: ["assets/images/J6A.png"],
                        isDarkTheme: true,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(width: 12),
              _ProductCard1(
                image: "assets/images/J3.png",
                name: "Air Jordan 3",
                type: "Men's Shoes",
                price: "₹15,995",
                textColor: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        image: "assets/images/J3.png",
                        name: "Air Jordan 3",
                        type: "Men's Shoes",
                        price: "₹ 15,995",
                        description:
                        "The Air Jordan 3 introduced the iconic elephant print and visible Air cushioning to the world. Designed by Tinker Hatfield, it's a masterpiece of sneaker design.",
                        additionalImages: ["assets/images/J3A.png"],
                        isDarkTheme: true,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        SizedBox(height: 24),
        SizedBox(height: 140, child: _JordanPromoCarousel()),
        SizedBox(height: 24),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 500,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage("assets/images/JS4.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              top: 10,
                left: 10,
                child: Container(
                  height: 100,
                    width: 100,
                    child: Image.asset("assets/images/Jordan.png"))),
            Positioned(
              bottom: 30,
              left: 25,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Tatum 4 'Bred'",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),),
                  Text("NEVER BE THE SAME",style: GoogleFonts.anton(textStyle: TextStyle(fontSize: 40,color: Colors.black)),),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                        return Tatum();
                      }));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                    ),
                    child: Text(
                      "Explore",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 16,),
        Center(
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/Jordan.png"),
              ),
            ),
          ),
        ),
        SizedBox(height: 16),
        Center(
          child: Text(
            "Thanks for flying with the fam.",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _ProductCard1 extends StatelessWidget {
  final String image;
  final String name;
  final String type;
  final String price;
  final VoidCallback onTap;
  final Color textColor;

  _ProductCard1({
    required this.image,
    required this.name,
    required this.type,
    required this.price,
    required this.onTap,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: SizedBox(
        width: 150,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 8),
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            Text(
              type,
              style: TextStyle(fontSize: 16, color: textColor.withOpacity(0.7)),
            ),
            Text(
              "MRP: $price",
              style: TextStyle(fontSize: 16, color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}

class JordanShopPage extends StatefulWidget {
  JordanShopPage({Key? key}) : super(key: key);

  @override
  State<JordanShopPage> createState() => _JordanShopPageState();
}

class _JordanShopPageState extends State<JordanShopPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
    return Column(
      children: [
        Container(
          color: Colors.black,
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey[500],
            labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            unselectedLabelStyle: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.normal,
            ),
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(text: "Streetwear"),
              Tab(text: "Sport"),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [JordanStreetwear(), JordanSport()],
          ),
        ),
      ],
    );
  }
}

class _PromoCarousel extends StatefulWidget {
  _PromoCarousel();

  @override
  State<_PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<_PromoCarousel> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> promos = [
    {
      "image": "assets/images/NC1.png",
      "title": "New Week, New Looks 🔊",
      "subtitle": "Give your wardrobe a boost with this week's fresh arrivals.",
    },
    {
      "image": "assets/images/NC2.png",
      "title": "Fresh Kicks Alert 👟",
      "subtitle": "Discover the latest drops before they're gone.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _controller,
            itemCount: promos.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              final promo = promos[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 8),
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade100,
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        promo["image"]!,
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            promo["title"]!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            promo["subtitle"]!,
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            promos.length,
                (index) => AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 4),
              height: 3,
              width: _currentPage == index ? 30 : 15,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? Colors.black
                    : Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _JordanPromoCarousel extends StatefulWidget {
  _JordanPromoCarousel();

  @override
  State<_JordanPromoCarousel> createState() => _JordanPromoCarouselState();
}

class _JordanPromoCarouselState extends State<_JordanPromoCarousel> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> promos = [
    {
      "image": "assets/images/JC1.png",
      "title": "Air Jordan Retro 🔥",
      "subtitle": "Step up your game with the new Jordan Retro collection.",
    },
    {
      "image": "assets/images/JC2.png",
      "title": "Flight Club Exclusives 🏀",
      "subtitle": "Unleash your inner legend with limited Jordan releases.",
    },
    {
      "image": "assets/images/JC3.png",
      "title": "Jordan Essentials 👟",
      "subtitle": "Elevate your street style with iconic Jordan apparel.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _controller,
            itemCount: promos.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              final promo = promos[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 8),
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade900,
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        promo["image"]!,
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            promo["title"]!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            promo["subtitle"]!,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            promos.length,
                (index) => AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 4),
              height: 3,
              width: _currentPage == index ? 30 : 15,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? Colors.white
                    : Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SearchDrawer extends StatefulWidget {
  final bool isDarkTheme;

  SearchDrawer({Key? key, this.isDarkTheme = false}) : super(key: key);

  @override
  State<SearchDrawer> createState() => _SearchDrawerState();
}

class _SearchDrawerState extends State<SearchDrawer> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<String> _searchResults = [];

  final List<Map<String, String>> _allProducts = [
    {"name": "Air Jordan 1", "type": "Men's Shoes", "price": "₹ 16,995"},
    {"name": "Air Jordan 3", "type": "Men's Shoes", "price": "₹ 15,995"},
    {"name": "Air Jordan 4", "type": "Men's Shoes", "price": "₹ 19,495"},
    {"name": "Air Jordan 5", "type": "Men's Shoes", "price": "₹ 16,595"},
    {"name": "Air Jordan 6", "type": "Men's Shoes", "price": "₹ 18,395"},
    {"name": "Air Jordan 11", "type": "Men's Shoes", "price": "₹ 20,295"},
    {
      "name": "Nike Air Force 1 '07",
      "type": "Men's Shoes",
      "price": "₹ 10,500",
    },
    {"name": "Nike Dunk Low Retro", "type": "Men's Shoes", "price": "₹ 8,295"},
    {"name": "Nike White Blazer", "type": "Men's Shoes", "price": "₹ 7,195"},
    {"name": "Nike Air Max 90", "type": "Men's Shoes", "price": "₹ 9,995"},
    {"name": "Nike Air Max 1", "type": "Men's Shoes", "price": "₹ 15,760"},
    {"name": "Nike Cortez Basic", "type": "Men's Shoes", "price": "₹ 9,995"},
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 300), () {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _searchResults = [];
      } else {
        _searchResults = _allProducts
            .where(
              (product) =>
          product["name"]!.toLowerCase().contains(
            query.toLowerCase(),
          ) ||
              product["type"]!.toLowerCase().contains(query.toLowerCase()),
        )
            .map((product) => product["name"]!)
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkTheme ? Colors.black : Colors.white;
    final textColor = widget.isDarkTheme ? Colors.white : Colors.black;
    final greyColor = widget.isDarkTheme ? Colors.grey[400] : Colors.grey[600];

    return Drawer(
      backgroundColor: bgColor,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: textColor),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: widget.isDarkTheme
                            ? Colors.grey[900]
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        controller: _searchController,
                        focusNode: _focusNode,
                        style: TextStyle(color: textColor, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: "Search",
                          hintStyle: TextStyle(color: greyColor),
                          prefixIcon: Icon(Icons.search, color: greyColor),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                            icon: Icon(Icons.clear, color: greyColor),
                            onPressed: () {
                              _searchController.clear();
                              _performSearch('');
                            },
                          )
                              : null,
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),
                        ),
                        onChanged: _performSearch,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: widget.isDarkTheme ? Colors.grey[800] : Colors.grey[300],
              height: 1,
            ),
            Expanded(
              child: _searchController.text.isEmpty
                  ? _buildPopularSearches(textColor, greyColor)
                  : _buildSearchResults(textColor, greyColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularSearches(Color textColor, Color? greyColor) {
    final popularSearches = [
      "Air Jordan 1",
      "Nike Air Force",
      "Running Shoes",
      "Basketball Shoes",
      "Air Max",
      "Dunk",
    ];

    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          "Popular Searches",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        SizedBox(height: 16),
        ...popularSearches.map(
              (search) => ListTile(
            leading: Icon(Icons.trending_up, color: greyColor),
            title: Text(search, style: TextStyle(color: textColor)),
            onTap: () {
              _searchController.text = search;
              _performSearch(search);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults(Color textColor, Color? greyColor) {
    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: greyColor),
            SizedBox(height: 16),
            Text(
              "No results found",
              style: TextStyle(fontSize: 18, color: greyColor),
            ),
            SizedBox(height: 8),
            Text(
              "Try searching for something else",
              style: TextStyle(fontSize: 14, color: greyColor),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final productName = _searchResults[index];
        final product = _allProducts.firstWhere(
              (p) => p["name"] == productName,
        );

        return ListTile(
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: widget.isDarkTheme ? Colors.grey[900] : Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.shopping_bag, color: greyColor),
          ),
          title: Text(
            product["name"]!,
            style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            product["type"]!,
            style: TextStyle(color: greyColor, fontSize: 12),
          ),
          trailing: Text(
            product["price"]!,
            style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
          ),
          onTap: () {
            Navigator.pop(context);
          },
        );
      },
    );
  }
}