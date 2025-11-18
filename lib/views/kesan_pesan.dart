import 'package:flutter/material.dart';

class KesanPesanPage extends StatelessWidget {
  const KesanPesanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50, 
      appBar: AppBar(
        title: Text(
          "Kesan & Pesan",
          style: TextStyle(color: Colors.grey.shade900), 
        ),
        backgroundColor: Colors.grey.shade100, 
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.grey.shade700), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            const SizedBox(height: 30),

            
            Card(
              color: Colors.grey.shade200, 
              elevation: 2, 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      "Kesan",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade900, 
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Mata kuliah Pemrograman Aplikasi Mobile memberikan pengalaman yang cukup berbeda dari mata kuliah lain. Banyak hal yang menantang untuk dipahami, dan butuh usaha lebih buat mengikuti materinya.",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: Colors.grey.shade800, 
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            
            Card(
              color: Colors.grey.shade200, 
              elevation: 2, 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      "Pesan",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade900, 
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Semoga ke depannya kegiatan belajar bisa lebih aktif dan interaktif, supaya materi yang disampaikan bisa lebih mudah dipahami oleh mahasiswa.",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: Colors.grey.shade800, 
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  "Poopyta by Ailyssa Rassvita",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600, 
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}