import 'package:flutter/material.dart';
import 'package:nikepro/Experiences.dart';
import 'dart:io';
import 'package:nikepro/Following.dart';
import 'package:nikepro/orders.dart';
import 'package:nikepro/pass.dart';
import 'package:nikepro/settings.dart';
import 'Interestmanager.dart';
import 'edit.dart';

class Profile extends StatefulWidget {
  Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final interestsManager = InterestsManager();

  void _navigateToEdit() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Edit()),
    );

    if (result == true) {
      setState(() {});
    }
  }

  void _navigateToFollowing() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Following()),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final displayImages = interestsManager.getDisplayImages();

    while (displayImages.length < 3) {
      displayImages.add('assets/images/NT${displayImages.length + 1}.jpg');
    }

    ImageProvider<Object> profileImageProvider;
    if (UserProfile.pickedProfileImagePath != null &&
        UserProfile.pickedProfileImagePath!.isNotEmpty) {
      profileImageProvider = FileImage(File(UserProfile.pickedProfileImagePath!));
    } else if (UserProfile.profileImage.isNotEmpty) {
      profileImageProvider = AssetImage(UserProfile.profileImage);
    } else {
      profileImageProvider = const AssetImage('assets/images/NW.jpg');
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              width: double.maxFinite,
              height: 450,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 70),
                    CircleAvatar(
                      backgroundImage: profileImageProvider,
                      radius: 45,
                    ),
                    SizedBox(height: 8),
                    Text(
                      "${UserProfile.firstName} ${UserProfile.lastName}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      UserProfile.cityState,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      UserProfile.bio,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 24),
                    OutlinedButton(
                      onPressed: _navigateToEdit,
                      child: Text(
                        "Edit Profile",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: StadiumBorder(),
                        minimumSize: Size(100, 50),
                      ),
                    ),
                    SizedBox(height: 24),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return Orders();
                                      },
                                    ),
                                  );
                                },
                                icon: Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 28,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "Orders",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                                    return Pass();
                                  }));
                                },
                                icon: Icon(
                                  Icons.qr_code,
                                  size: 28,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "Pass",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                                    return Exp();
                                  }));
                                },
                                icon: Icon(
                                  Icons.event,
                                  size: 28,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "Events",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                                    return SettingsPage();
                                  }));
                                },
                                icon: Icon(
                                  Icons.settings_outlined,
                                  size: 28,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "Settings",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {},
                child: ListTile(
                  title: Text("Inbox", style: TextStyle(fontSize: 20)),
                  subtitle: Text(
                    "View messages",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            Divider(),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {},
                child: ListTile(
                  title: Text(
                    "Your Nike Member Benefits",
                    style: TextStyle(fontSize: 20),
                  ),
                  subtitle: Text(
                    "2 Benefits",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            Divider(),
            SizedBox(height: 8),
            InkWell(
              onTap: _navigateToFollowing,
              child: ListTile(
                title: Text("Following", style: TextStyle(fontSize: 20)),
                trailing: TextButton(
                  onPressed: _navigateToFollowing,
                  child: Text(
                    "Edit",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(displayImages[0]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(displayImages[1]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(displayImages[2]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Container(
              width: double.maxFinite,
              height: 60,
              color: Colors.grey.withOpacity(0.3),
              child: Center(child: Text("Member Since October 2025")),
            ),
          ],
        ),
      ),
    );
  }
}