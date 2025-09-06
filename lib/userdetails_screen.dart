import 'package:flutter/material.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({super.key});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  bool notificationsEnabled = true;
  bool darkMode = true;
  bool twoFactorAuth = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24),
              color: const Color(0xFF1A1A1A),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(
                          "https://via.placeholder.com/150", // Replace with user image
                        ),
                      ),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.purpleAccent,
                        child: const Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Alex Morgan",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "@alexmorgan",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Personal Information
            buildSectionTitle("PERSONAL INFORMATION"),
            buildInfoTile(Icons.person, "Full Name", "Alex Morgan"),
            buildInfoTile(Icons.email, "Email", "alex.morgan@example.com"),
            buildInfoTile(Icons.phone, "Phone", "+1 (555) 123-4567"),
            buildInfoTile(Icons.location_on, "Location", "San Francisco, CA"),

            const SizedBox(height: 16),

            // Account Settings
            buildSectionTitle("ACCOUNT SETTINGS"),
            buildInfoTile(Icons.language, "Language", "English (US)"),
            buildSwitchTile(
              "Notifications",
              notificationsEnabled,
              (val) => setState(() => notificationsEnabled = val),
            ),
            buildSwitchTile(
              "Dark Mode",
              darkMode,
              (val) => setState(() => darkMode = val),
            ),

            const SizedBox(height: 16),

            // Security
            buildSectionTitle("SECURITY"),
            buildInfoTile(Icons.lock, "Password", "Last changed 30 days ago"),
            buildSwitchTile(
              "Two-Factor Authentication",
              twoFactorAuth,
              (val) => setState(() => twoFactorAuth = val),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1A1A1A),
        selectedItemColor: Colors.purpleAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: "Add"),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Alerts",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF1A1A1A),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget buildInfoTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.purpleAccent),
      title: Text(title, style: const TextStyle(color: Colors.white70)),
      subtitle: Text(value, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(Icons.edit, color: Colors.grey),
      tileColor: const Color(0xFF1E1E1E),
    );
  }

  Widget buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeThumbColor: Colors.purpleAccent,
      inactiveThumbColor: Colors.grey,
      title: Text(title, style: const TextStyle(color: Colors.white70)),
      tileColor: const Color(0xFF1E1E1E),
    );
  }
}
