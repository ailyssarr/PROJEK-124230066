import 'package:flutter/material.dart';
import '../services/user_hive_service.dart';
import 'home.dart';
import 'register.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();
  bool isLoading = false;

  void _login() async {
    final username = usernameC.text.trim();
    final password = passwordC.text.trim();

    setState(() => isLoading = true);
    final success = await UserHiveService.login(username, password);
    setState(() => isLoading = false);

    if (success) {
      await UserHiveService.saveSession(username);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Incorrect username atau password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50, 
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "POOPYTA",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade900, 
              ),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: usernameC,
              style: TextStyle(color: Colors.grey.shade900), 
              decoration: InputDecoration(
                labelText: "Username",
                labelStyle: TextStyle(color: Colors.grey.shade700), 
                filled: true,
                fillColor: Colors.grey.shade200, 
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none, 
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade700, width: 1), 
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passwordC,
              obscureText: true,
              style: TextStyle(color: Colors.grey.shade900), 
              decoration: InputDecoration(
                labelText: "Password",
                labelStyle: TextStyle(color: Colors.grey.shade700), 
                filled: true,
                fillColor: Colors.grey.shade200, 
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none, 
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade700, width: 1), 
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : _login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade900, 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0, 
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white) 
                    : const Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white, 
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 15),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterPage()),
              ),
              child: Text(
                "Don't have an account? Register here",
                style: TextStyle(color: Colors.grey.shade800), 
              ),
            ),
          ],
        ),
      ),
    );
  }
}