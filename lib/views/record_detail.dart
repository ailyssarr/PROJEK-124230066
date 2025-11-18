import 'package:flutter/material.dart';

class RecordDetailPage extends StatelessWidget {
  final Map<String, dynamic> record;

  const RecordDetailPage({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    // Ambil dateTime lalu pecah jadi tanggal & jam
    final dateTime = DateTime.parse(record['dateTime']);
    final date = "${dateTime.day}-${dateTime.month}-${dateTime.year}";
    final time =
        "${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}";

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          "Record Detail",
          style: TextStyle(color: Colors.grey.shade900),
        ),
        backgroundColor: Colors.grey.shade100,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.grey.shade700),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                record['title'] ?? '',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade900,
                ),
              ),
              const SizedBox(height: 10),

              // Tanggal
              Row(
                children: [
                  Icon(Icons.calendar_today,
                      size: 18, color: Colors.grey.shade800),
                  const SizedBox(width: 6),
                  Text(
                    date,
                    style:
                        TextStyle(fontSize: 14, color: Colors.grey.shade700),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Jam
              Row(
                children: [
                  Icon(Icons.access_time,
                      size: 18, color: Colors.grey.shade800),
                  const SizedBox(width: 6),
                  Text(
                    time,
                    style:
                        TextStyle(fontSize: 14, color: Colors.grey.shade700),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Lokasi
              Row(
                children: [
                  Icon(Icons.location_on,
                      size: 18, color: Colors.grey.shade800),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      "Lat: ${record['latitude']}, Long: ${record['longitude']}",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                ],
              ),

              Divider(height: 30, color: Colors.grey.shade400),

              // Deskripsi
              Text(
                "Description:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade900,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                record['description'] ?? '',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
