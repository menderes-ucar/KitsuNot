import 'package:flutter/material.dart';

class Bottombar extends StatefulWidget {
  const Bottombar({super.key});

  @override
  State<Bottombar> createState() => _BottombarState();
}

class _BottombarState extends State<Bottombar> {
  int _selectedIndex = 0;

  // Her tab için açılacak sayfalar
  final List<Widget> _pages = const [
    Center(child: Text("🏠 Ana Sayfa")),
    Center(child: Text("📅 Takvim")),
    Center(child: Text("📊 İstatistik")),
    Center(child: Text("📝 Not")),
    Center(child: Text("⚙️ Ayarlar")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return  BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: Color(0xFF312E3A),
          unselectedItemColor: Color(0xFF390DD9),
        type: BottomNavigationBarType.fixed,
        items: const[
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Ana Sayfa"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: "Takvim"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: "İstatistik"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Ayarlar"
          ),
        ],
    );
  }
}
