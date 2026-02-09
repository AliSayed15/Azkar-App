import 'package:flutter/material.dart';
import 'package:azkar_app/features/azkar/presentation/azkar_categories_page.dart';
import 'package:azkar_app/features/quran/presentation/quran_page.dart';

class AzkarHomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const AzkarHomePage({super.key, required this.onToggleTheme});

  @override
  State<AzkarHomePage> createState() => _AzkarHomePageState();
}

class _AzkarHomePageState extends State<AzkarHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const AzkarCategoriesPage(),
    const QuranPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF00353b), // نفس لون العنوان
        selectedItemColor: Colors.white,          // العنصر المختار أبيض
        unselectedItemColor: Colors.green.shade200, // الغير مختار أخضر فاتح
        type: BottomNavigationBarType.fixed,
        elevation: 8, // ظل خفيف للبار
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book, size: 28),
            label: "الأذكار",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book, size: 28),
            label: "القرآن",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF01565D), // نفس اللون علشان يندمج
        onPressed: widget.onToggleTheme,
        child: const Icon(Icons.brightness_6, color: Colors.white),
      ),
    );
  }
}