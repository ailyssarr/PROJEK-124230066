import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NutritionPage extends StatefulWidget {
  const NutritionPage({super.key});

  @override
  State<NutritionPage> createState() => _NutritionPageState();
}

class _NutritionPageState extends State<NutritionPage> {
  final TextEditingController _queryController = TextEditingController();
  bool isLoading = false;
  Map<String, dynamic>? nutritionData;

  Future<void> fetchNutrition(String query) async {
    setState(() => isLoading = true);
    const apiKey = 'EwKYgD8OL4QuyYOknq/Z3g==N3c9BdHSXZ0wzL0t';
    final url =
        Uri.parse('https://api.calorieninjas.com/v1/nutrition?query=$query');

    try {
      final response = await http.get(url, headers: {'X-Api-Key': apiKey});
      if (response.statusCode == 200) {
        setState(() {
          nutritionData = jsonDecode(response.body);
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          "Nutrition Info",
          style: TextStyle(color: Colors.grey.shade900), 
        ),
        backgroundColor: Colors.grey.shade100, 
        elevation: 0, 
        iconTheme: IconThemeData(color: Colors.grey.shade700), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            TextField(
              controller: _queryController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.grey.shade700), 
                labelText: "Enter food name (e.g. banana, rice)",
                labelStyle: TextStyle(color: Colors.grey.shade700), 
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade700, width: 2), 
                ),
              ),
              cursorColor: Colors.grey.shade700
            ),
            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade900, 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.search, color: Colors.white), 
                label: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Search Nutrition",
                        style: TextStyle(
                          color: Colors.white, 
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                onPressed: isLoading
                    ? null
                    : () {
                        if (_queryController.text.isNotEmpty) {
                          fetchNutrition(_queryController.text);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please enter a food name"),
                            ),
                          );
                        }
                      },
              ),
            ),

            const SizedBox(height: 30),

            if (nutritionData != null)
              Expanded(
                child: ListView.builder(
                  itemCount: (nutritionData!['items'] as List).length,
                  itemBuilder: (context, index) {
                    final item = nutritionData!['items'][index];
                    return Card(
                      color: Colors.grey.shade200, 
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        leading: Icon(Icons.local_dining, color: Colors.grey.shade800), 
                        title: Text(
                          item['name'].toString().toUpperCase(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade900, 
                          ),
                        ),
                        subtitle: Text(
                          "Calories: ${item['calories']}\n"
                          "Protein: ${item['protein_g']} g\n"
                          "Carbs: ${item['carbohydrates_total_g']} g\n"
                          "Fat: ${item['fat_total_g']} g",
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}