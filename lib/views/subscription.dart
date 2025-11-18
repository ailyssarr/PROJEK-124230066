import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'login.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  String selectedCurrency = 'IDR';
  Map<String, double> rates = {};
  bool isLoading = true;

  double monthlyPriceUSD = 3.0;
  double yearlyPriceUSD = 30.0;

  @override
  void initState() {
    super.initState();
    fetchRates();
  }

  Future<void> fetchRates() async {
    try {
      final url = Uri.parse('https://api.exchangerate.host/latest?base=USD');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data != null && data['rates'] != null) {
          final fetchedRates = Map<String, dynamic>.from(data['rates']);

          setState(() {
            rates = fetchedRates.map(
              (key, value) => MapEntry(key, (value as num).toDouble()),
            );
            isLoading = false;
          });
        } else {
          throw Exception("Invalid API response");
        }
      } else {
        throw Exception("Failed to fetch rates");
      }
    } catch (e) {
      setState(() {
        rates = {
          'USD': 1.0,
          'IDR': 16000.0,
          'EUR': 0.9,
          'JPY': 150.0,
          'GBP': 0.78,
        };
        isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("⚠️ Using fallback rates — $e")));
    }
  }

  double convertPrice(double baseUSD) {
    if (rates.isEmpty) return baseUSD;
    return baseUSD * (rates[selectedCurrency] ?? 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50, 
      appBar: AppBar(
        title: const Text("Subscription", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.grey.shade50, 
        elevation: 0, 
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.black))
          : Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Choose your plan:",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, 
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Text("Currency: ", style: TextStyle(fontSize: 16, color: Colors.black)),
                      const SizedBox(width: 10),
                      DropdownButton<String>(
                        value: selectedCurrency,
                        dropdownColor: Colors.grey.shade200, 
                        style: const TextStyle(color: Colors.black), 
                        items: const [
                          DropdownMenuItem(value: 'IDR', child: Text("IDR", style: TextStyle(color: Colors.black))),
                          DropdownMenuItem(value: 'USD', child: Text("USD", style: TextStyle(color: Colors.black))),
                          DropdownMenuItem(value: 'EUR', child: Text("EUR", style: TextStyle(color: Colors.black))),
                          DropdownMenuItem(value: 'JPY', child: Text("JPY", style: TextStyle(color: Colors.black))),
                          DropdownMenuItem(value: 'GBP', child: Text("GBP", style: TextStyle(color: Colors.black))),
                        ],
                        onChanged: (value) {
                          setState(() => selectedCurrency = value!);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400), 
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Monthly Plan",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "${convertPrice(monthlyPriceUSD).toStringAsFixed(2)} $selectedCurrency / month",
                          style: const TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                 
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200, 
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400), 
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Yearly Plan",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "${convertPrice(yearlyPriceUSD).toStringAsFixed(2)} $selectedCurrency / year",
                          style: const TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                 
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade800, 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0, 
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Continue to Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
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