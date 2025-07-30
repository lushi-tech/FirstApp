import 'package:flutter/material.dart';
import 'package:app/screens/log_in_screen.dart';
import 'package:app/screens/categories_screen.dart';
import 'package:app/screens/about_us.dart';
import 'package:app/screens/contact_us_screen.dart';
import 'package:app/screens/privacy_policy_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // HEADER - MENU
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color.fromARGB(255, 118, 222, 86), Color.fromARGB(255, 241, 236, 234)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
            child: Row(
              children: const [
                Icon(Icons.menu, size: 28, color: Colors.white),
                SizedBox(width: 12),
                Text(
                  'Menu',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          _buildDrawerItem(
            icon: Icons.category,
            label: 'Categories',
            color: const Color.fromARGB(255, 118, 222, 86),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CategoriesScreen()));
            },
          ),

          _buildDrawerItem(
            icon: Icons.info_outline,
            label: 'About Us',
            color: const Color.fromARGB(255, 118, 222, 86),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => AboutUsScreen()));
            },
          ),

          _buildDrawerItem(
            icon: Icons.privacy_tip_outlined,
            label: 'Privacy Policy',
            color: const Color.fromARGB(255, 118, 222, 86),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => PrivacyPolicyScreen()));
            },
          ),

          const Spacer(),

          const Divider(thickness: 1),

          _buildDrawerItem(
            icon: Icons.contact_mail_outlined,
            label: 'Contact Us',
            color: const Color.fromARGB(255, 118, 222, 86),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ContactUsScreen()));
            },
          ),

          _buildDrawerItem(
            icon: Icons.logout,
            label: 'Log Out',
            color: const Color.fromARGB(255, 118, 222, 86),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                (route) => false,
              );
            },
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color, size: 26),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
