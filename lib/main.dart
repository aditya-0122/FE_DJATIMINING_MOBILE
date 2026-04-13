import 'package:flutter/material.dart';

// Import semua file (Pastikan nama filenya sudah benar di folder lib)
import 'login_page.dart';
import 'analytics_report_page.dart'; 
import 'repair_status_page.dart';
import 'damage_report_page.dart';
import 'profile_page.dart';
import 'mechanic_history_page.dart';
import 'mechanic_flow.dart';
import 'mechanic_profile_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFF9A825),
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const LoginPage(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  final String userRole;
  const MainNavigation({super.key, required this.userRole});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // 1. MENU UNTUK OPERATOR (SAYA PAKAI AnalyticsReportPage)
    final List<Widget> operatorPages = [
      const AnalyticsReportPage(), // NAMA INI HARUS SAMA DENGAN DI FILE ANALYTICS
      const RepairStatusPage(),
      const DamageReportPage(),
      const ProfilePage(),
    ];

    // 2. MENU UNTUK MEKANIK
    final List<Widget> mechanicPages = [
      const MechanicHistoryPage(),
      const MechanicTasksFlow(),
      const MechanicProfilePage(),
    ];

    final List<Widget> activePages = 
        widget.userRole == "MECHANIC" ? mechanicPages : operatorPages;

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: activePages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFF9A825),
        unselectedItemColor: Colors.white24,
        onTap: (i) => setState(() => _selectedIndex = i),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E1E1E),
        items: widget.userRole == "MECHANIC" ? _buildMecItems() : _buildOpItems(),
      ),
    );
  }

  List<BottomNavigationBarItem> _buildOpItems() => const [
    BottomNavigationBarItem(icon: Icon(Icons.analytics_outlined), label: 'Analytics'),
    BottomNavigationBarItem(icon: Icon(Icons.track_changes), label: 'Status'),
    BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Report'),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
  ];

  List<BottomNavigationBarItem> _buildMecItems() => const [
    BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
    BottomNavigationBarItem(icon: Icon(Icons.assignment_outlined), label: 'Tasks'),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
  ];
}