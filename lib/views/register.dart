import 'package:flutter/material.dart';
import '../services/user_hive_service.dart';
import 'subscription.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final usernameC = TextEditingController();
  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  bool isLoading = false;

  void _register() async {
    final username = usernameC.text.trim();
    final password = passwordC.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("fill in all fields first")),
      );
      return;
    }

    setState(() => isLoading = true);
    try {
      await UserHiveService.register(username, password);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("account created successfully ✅")),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SubscriptionPage()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50, 
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        color: Colors.grey.shade50, 
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),

                
                Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.person_add_alt_1_rounded,
                        size: 70,
                        color: Colors.grey.shade700, 
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Creat New Account",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.black, 
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Start your journey with us",
                        style: TextStyle(
                          color: Colors.grey.shade600, 
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                
                _buildTextField(
                  controller: usernameC,
                  label: "Username",
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 18),

                
                _buildTextField(
                  controller: emailC,
                  label: "Email",
                  icon: Icons.email_outlined,
                ),
                const SizedBox(height: 18),

                
                _buildTextField(
                  controller: passwordC,
                  label: "Password",
                  icon: Icons.lock_outline,
                  obscureText: true,
                ),
                const SizedBox(height: 30),


                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black, 
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0, 
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "Register Now",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white, 
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 25),

               
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "already have a account? ",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.black), 
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey.shade600), 
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey.shade700), 
        filled: true,
        fillColor: Colors.grey.shade200, 
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none, 
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade800, width: 1), 
        ),
      ),
    );
  }
}