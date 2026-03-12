import 'package:flutter/material.dart';

import 'Interestmanager.dart';



class Following extends StatefulWidget {
  const Following({super.key});

  @override
  State<Following> createState() => _FollowingState();
}

class _FollowingState extends State<Following> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final interestsManager = InterestsManager();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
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
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Your interests",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              unselectedLabelStyle: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.normal),
              indicatorColor: Colors.black,
              indicatorWeight: 3,
              tabs: [
                Tab(text: "Sports"),
                Tab(text: "Products"),
                Tab(text: "Teams"),
                Tab(text: "Cities"),
                Tab(text: "Athletes"),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSportsTab(),
                _buildProductsTab(),
                _buildTeamsTab(),
                _buildCitiesTab(),
                _buildAthletesTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSportsTab() {
    final sports = [
      {'name': 'Football', 'image': 'assets/images/NT1.jpg'},
      {'name': 'Lifestyle', 'image': 'assets/images/NT2.jpg'},
      {'name': 'Running', 'image': 'assets/images/NT3.jpg'},
      {'name': 'Basketball', 'image': 'assets/images/NT1.jpg'},
      {'name': 'Cross Training', 'image': 'assets/images/NT2.jpg'},
      {'name': 'Dance', 'image': 'assets/images/NT3.jpg'},
      {'name': 'Golf', 'image': 'assets/images/NT1.jpg'},
    ];

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: sports.length,
      separatorBuilder: (context, index) =>
          Divider(height: 1, color: Colors.grey.shade300),
      itemBuilder: (context, index) {
        final sport = sports[index];
        final isSelected = interestsManager.isSportSelected(sport['name']!);

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 100,
            height: 100,
            child: Image.asset(
              sport['image']!,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            sport['name']!,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          trailing: Checkbox(
            value: isSelected,
            activeColor: Colors.black,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4)),
            onChanged: (value) {
              setState(() {
                interestsManager.toggleSport(sport['name']!, sport['image']!);
              });
            },
          ),
          onTap: () {
            setState(() {
              interestsManager.toggleSport(sport['name']!, sport['image']!);
            });
          },
        );
      },
    );
  }

  Widget _buildProductsTab() {
    final products = [
      {'name': 'ACG', 'image': 'assets/images/N1.png'},
      {'name': 'Air Force 1', 'image': 'assets/images/N1.png'},
      {'name': 'Air Max', 'image': 'assets/images/N4.png'},
      {'name': 'Big and Tall', 'image': 'assets/images/N2.png'},
      {'name': 'Girls', 'image': 'assets/images/N3.png'},
      {'name': 'Jordan', 'image': 'assets/images/J1.png'},
      {'name': 'Kobe', 'image': 'assets/images/J2.png'},
      {'name': 'Maternity', 'image': 'assets/images/N5.png'},
      {'name': 'Nike and LEGO® Partnership', 'image': 'assets/images/N6.png'},
      {'name': 'Nike By You', 'image': 'assets/images/NL1.png'},
      {'name': 'Nike For Boys', 'image': 'assets/images/NL2.png'},
      {'name': 'Nike Sportswear', 'image': 'assets/images/NL3.png'},
      {'name': 'NikeLab', 'image': 'assets/images/NL4.png'},
      {'name': 'Plus Size', 'image': 'assets/images/N1.png'},
      {'name': 'SNKRS', 'image': 'assets/images/N2.png'},
      {'name': 'Sustainable Materials', 'image': 'assets/images/N3.png'},
    ];

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: products.length,
      separatorBuilder: (context, index) =>
          Divider(height: 1, color: Colors.grey.shade300),
      itemBuilder: (context, index) {
        final product = products[index];
        final isSelected = interestsManager.isProductSelected(product['name']!);

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 100,
            height: 100,
            child: Image.asset(
              product['image']!,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            product['name']!,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          trailing: Checkbox(
            value: isSelected,
            activeColor: Colors.black,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4)),
            onChanged: (value) {
              setState(() {
                interestsManager.toggleProduct(
                    product['name']!, product['image']!);
              });
            },
          ),
          onTap: () {
            setState(() {
              interestsManager.toggleProduct(
                  product['name']!, product['image']!);
            });
          },
        );
      },
    );
  }

  Widget _buildTeamsTab() {
    final teams = [
      {'name': 'National Team', 'image': 'assets/images/Nike.png'},
      {'name': 'NBA', 'image': 'assets/images/N1.png'},
      {'name': 'NWSL', 'image': 'assets/images/N2.png'},
      {'name': 'Soccer - Club', 'image': 'assets/images/N3.png'},
    ];

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: teams.length,
      separatorBuilder: (context, index) =>
          Divider(height: 1, color: Colors.grey.shade300),
      itemBuilder: (context, index) {
        final team = teams[index];

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 100,
            height: 100,
            child: Image.asset(
              team['image']!,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            team['name']!,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          trailing: Icon(Icons.chevron_right, color: Colors.grey),
          onTap: () {},
        );
      },
    );
  }

  Widget _buildCitiesTab() {
    final cities = [
      {'name': 'Bangkok', 'image': 'assets/images/NT1.jpg'},
      {'name': 'Manila', 'image': 'assets/images/NT2.jpg'},
      {'name': 'New York City', 'image': 'assets/images/NT3.jpg'},
      {'name': 'Singapore', 'image': 'assets/images/NT1.jpg'},
    ];

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: cities.length,
      separatorBuilder: (context, index) =>
          Divider(height: 1, color: Colors.grey.shade300),
      itemBuilder: (context, index) {
        final city = cities[index];
        final isSelected = interestsManager.isCitySelected(city['name']!);

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 100,
            height: 100,
            child: Image.asset(
              city['image']!,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            city['name']!,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          trailing: Checkbox(
            value: isSelected,
            activeColor: Colors.black,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4)),
            onChanged: (value) {
              setState(() {
                interestsManager.toggleCity(city['name']!, city['image']!);
              });
            },
          ),
          onTap: () {
            setState(() {
              interestsManager.toggleCity(city['name']!, city['image']!);
            });
          },
        );
      },
    );
  }

  Widget _buildAthletesTab() {
    final athletes = [
      {'name': 'College Athletics', 'image': 'assets/images/Nike.png'},
      {'name': 'Football - International', 'image': 'assets/images/NF1.png'},
      {'name': 'Gymnastics', 'image': 'assets/images/NF2.png'},
      {'name': 'NBA', 'image': 'assets/images/N1.png'},
      {'name': 'Tennis', 'image': 'assets/images/N2.png'},
      {'name': 'Track and Field', 'image': 'assets/images/N3.png'},
      {'name': 'WNBA', 'image': 'assets/images/N4.png'},
    ];

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: athletes.length,
      separatorBuilder: (context, index) =>
          Divider(height: 1, color: Colors.grey.shade300),
      itemBuilder: (context, index) {
        final athlete = athletes[index];

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 100,
            height: 100,
            child: Image.asset(
              athlete['image']!,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            athlete['name']!,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          trailing: Icon(Icons.chevron_right, color: Colors.grey),
          onTap: () {},
        );
      },
    );
  }
}
