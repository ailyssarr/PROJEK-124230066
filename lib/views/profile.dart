import 'package:flutter/material.dart';
import '../services/user_hive_service.dart';
import 'login.dart';
import 'subscription.dart'; 
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _logout(BuildContext context) async {
    await UserHiveService.clearSession(); 
    await UserHiveService.logout();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50, 
      appBar: AppBar(
        title: Text(
          "Profile",
          style: TextStyle(color: Colors.grey.shade900), 
        ),
        backgroundColor: Colors.grey.shade100, 
        elevation: 0, 
        iconTheme: IconThemeData(color: Colors.grey.shade700), 
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            CircleAvatar(
              radius: 60,
              backgroundImage: const AssetImage('assets/profile.jpg'),
              backgroundColor: Colors.grey.shade300, 
            ),
            const SizedBox(height: 20),

            Text(
              "Ailyssa Rassvita",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade900,
              ),
            ),

            const SizedBox(height: 40),

            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200, 
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400.withOpacity(0.2), 
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.info_outline, color: Colors.grey.shade800),
                    title: Text("NIM"),
                    trailing: Text(
                      "124230066",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                  Divider(color: Colors.grey.shade400), 
                  ListTile(
                    leading: Icon(Icons.school_outlined, color: Colors.grey.shade800), 
                    title: Text("Kelas"),
                    trailing: Text(
                      "PAM SI-B",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                  Divider(color: Colors.grey.shade400), 
                  ListTile(
                    leading: Icon(Icons.subscriptions, color: Colors.grey.shade800), 
                    title: Text("Subscription"), 
                    trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade600), 
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SubscriptionPage()),
                      );
                    },
                  ),
                  Divider(color: Colors.grey.shade400), 
                  ListTile(
                    leading: Icon(Icons.help_outline, color: Colors.grey.shade800), 
                    title: Text("Help & Support"),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade900, 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _logout(context),
                child: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.white, 
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}