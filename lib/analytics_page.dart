import 'package:flutter/material.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "Analytics", 
          style: TextStyle(color: Color(0xFFF9A825), fontWeight: FontWeight.bold)
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Tombol merah sudah dihapus dari sini
            
            _buildStatCard("Total Hour Meter", "4,500.50 HRS", Icons.timer),
            _buildStatCard("Annual Service", "12 Times", Icons.settings),
            _buildStatCard("Fuel Consumption", "4,250 Liters", Icons.local_gas_station),
            
            const SizedBox(height: 20),
            
            // Placeholder untuk grafik (Chart) jika diperlukan nanti
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "Monthly Activity Chart", 
                  style: TextStyle(color: Colors.white24)
                )
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E), 
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFF9A825), size: 30),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title, 
                style: const TextStyle(color: Colors.white54, fontSize: 12)
              ),
              Text(
                value, 
                style: const TextStyle(
                  color: Colors.white, 
                  fontSize: 18, 
                  fontWeight: FontWeight.bold
                )
              ),
            ],
          ),
        ],
      ),
    );
  }
}