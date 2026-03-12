import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String email = "sidhuxplore4@gmail.com";
  String mobileNumber = "";
  String dateOfBirth = "5/18/02";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        children: [
          _buildSettingTile(
            title: 'Email',
            value: email,
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Mobile Number',
            value: mobileNumber.isEmpty ? 'Add' : mobileNumber,
            valueColor: mobileNumber.isEmpty ? Colors.grey : Colors.black,
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Date of Birth',
            value: dateOfBirth,
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Units of Measure',
            onTap: () {},
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'Country/Region',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Store Language',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Shopping Settings',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Shipping Information',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Payment Information',
            onTap: () {},
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'Privacy',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Profile Visibility',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Blocked Users',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Workout Info',
            onTap: () {},
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'Find a Nike Store',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Get Support',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Find an Event',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Explore Our Apps',
            onTap: () {},
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'About This Version',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Terms of Use',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Privacy Policy',
            onTap: () {},
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'Notifications',
            onTap: () {},
          ),
          _buildDivider(),
          _buildSettingTile(
            title: 'Location Settings',
            onTap: () {},
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'Terms of Sale',
            onTap: () {},
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'Delete Account',
            titleColor: Colors.red,
            onTap: () {
              _showDeleteAccountDialog();
            },
          ),
          _buildSectionDivider(),
          _buildSettingTile(
            title: 'Log Out',
            onTap: () {
              _showLogOutDialog();
            },
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSettingTile({
    required String title,
    String? value,
    Color? titleColor,
    Color? valueColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: titleColor ?? Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
            if (value != null)
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  color: valueColor ?? Colors.grey.shade600,
                  fontWeight: FontWeight.w400,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade200,
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildSectionDivider() {
    return Container(
      height: 12,
      color: Colors.grey.shade100,
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Account'),
        content: Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.black)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle account deletion
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showLogOutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Log Out'),
        content: Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.black)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle log out
            },
            child: Text('Log Out', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}