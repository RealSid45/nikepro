import 'package:flutter/material.dart';
import 'package:nikepro/storyDetails.dart';

class Stories extends StatefulWidget {
  const Stories({super.key});

  @override
  State<Stories> createState() => _StoriesState();
}

class _StoriesState extends State<Stories> {
  final List<Map<String, dynamic>> stories = [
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
    {
      "image": "assets/images/H4.png",
      "category": "Product care",
      "title": "How to break in new running shoes",
      "images": [
        "assets/images/H4.png",
        "assets/images/NR1.png",
        "assets/images/NR2.png",
      ],
      "content": [
        "Getting new running shoes is exciting, but wearing them straight out of the box for a long run can lead to blisters and discomfort. Properly breaking in your shoes ensures they mold to your feet for optimal performance.",
        "Start by wearing your new shoes around the house for short periods. This allows the materials to begin conforming to your foot shape without the stress of actual running.",
        "For your first run, keep it short—no more than 2-3 kilometers. Pay attention to how your feet feel and any areas where the shoe might be rubbing.",
        "Gradually increase your running distance over the next week or two. Mix in your new shoes with your old ones, alternating between them to give your feet time to adjust.",
        "If you notice any hot spots or areas of discomfort, adjust your lacing technique. Different lacing patterns can alleviate pressure on specific areas of your foot.",
        "Remember, most modern running shoes don't require extensive breaking in thanks to advanced materials and construction. If your shoes are still uncomfortable after a few runs, they might not be the right fit for your feet.",
        "Pro tip: Never wear brand new shoes for a race or long run. Give yourself at least 2-3 weeks and 40-60 kilometers to properly break them in.",
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_sharp),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.fromLTRB(24.0, 8.0, 0, 0),
              child: Text(
                "Stories For You",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
              ),
            ),
            SizedBox(height: 20),
            ...stories.map((story) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: InkWell(
                  onTap: () {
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
                          image: DecorationImage(
                            image: AssetImage(story["image"]),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      ListTile(
                        title: Text(
                          story["category"],
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        subtitle: Text(
                          story["title"],
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),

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
            Center(child: Text("You're up to speed")),
            SizedBox(height: 64),
          ],
        ),
      ),
    );
  }
}