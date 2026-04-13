import 'package:flutter/material.dart';

// NAMA CLASS: AnalyticsReportPage (Harus sama dengan di main.dart)
class AnalyticsReportPage extends StatelessWidget {
  const AnalyticsReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("UNIT ANALYTICS", style: TextStyle(color: Color(0xFFF9A825), fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- BAGIAN HM, FUEL, & SERVICE (VIEW ONLY) ---
            const Text("Fleet Performance Overview", style: TextStyle(color: Colors.white38, fontSize: 12)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildInfoCard("Total HM", "1,240 hrs", Icons.timer, Colors.blue)),
                const SizedBox(width: 12),
                Expanded(child: _buildInfoCard("Avg Fuel", "18.5 L/h", Icons.local_gas_station, Colors.orange)),
              ],
            ),
            const SizedBox(height: 12),
            _buildWideInfoCard("Annual Service", "8 Times Completed", Icons.build_circle, Colors.green),
            
            const SizedBox(height: 32),
            const Divider(color: Colors.white10),
            const SizedBox(height: 24),

            // --- BAGIAN UNIT TRACKING (BISA DIKLIK KE DETAIL) ---
            const Text("Unit Progress Tracking", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _buildTrackingRow(context, "Excavator EX-01", "Diagnosing", Colors.orange, "HM: 450 hrs | Fuel: 12 L/h"),
            _buildTrackingRow(context, "Dump Truck DT-05", "Repairing", Colors.blue, "HM: 890 hrs | Fuel: 25 L/h"),
            _buildTrackingRow(context, "Bulldozer BZ-03", "On Hold", Colors.red, "HM: 320 hrs | Fuel: 20 L/h"),
          ],
        ),
      ),
    );
  }

  // Widget Kartu Kecil
  Widget _buildInfoCard(String t, String v, IconData i, Color c) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(i, color: c, size: 20),
      const SizedBox(height: 12),
      Text(t, style: const TextStyle(color: Colors.white38, fontSize: 10)),
      Text(v, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
    ]),
  );

  // Widget Kartu Lebar
  Widget _buildWideInfoCard(String t, String v, IconData i, Color c) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12)),
    child: Row(children: [
      Icon(i, color: c, size: 30),
      const SizedBox(width: 16),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(t, style: const TextStyle(color: Colors.white38, fontSize: 12)),
        Text(v, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ]),
    ]),
  );

  // Widget List yang bisa diklik ke detail View Only
  Widget _buildTrackingRow(BuildContext context, String unit, String status, Color color, String sub) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => OperatorDetailOnly(unit: unit, status: status, color: color, info: sub))),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12)),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(unit, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text(sub, style: const TextStyle(color: Colors.white24, fontSize: 10)),
          ]),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
            child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11)),
          ),
        ]),
      ),
    ),
  );
}

// --- HALAMAN DETAIL VIEW ONLY (TIDAK ADA TOMBOL UPDATE) ---
class OperatorDetailOnly extends StatelessWidget {
  final String unit, status, info;
  final Color color;
  const OperatorDetailOnly({super.key, required this.unit, required this.status, required this.color, required this.info});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Technical Details")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(unit, style: const TextStyle(color: Color(0xFFF9A825), fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Status: $status", style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          const Text("ACTIVITY LOGS:", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
            child: Text("Technical Data: $info\n\nMekanik sedang melakukan inspeksi rutin pada komponen utama unit.", style: const TextStyle(color: Colors.white70)),
          ),
          const Spacer(),
          // FOOTER TANPA TOMBOL
          const Center(child: Text("VIEW ONLY MODE\nOperator cannot modify data.", textAlign: TextAlign.center, style: TextStyle(color: Colors.white10, fontSize: 10))),
          const SizedBox(height: 20),
        ]),
      ),
    );
  }
}