import 'package:flutter/material.dart';
import 'package:azkar_app/features/azkar/presentation/azkar_categories_page.dart';
import 'package:azkar_app/features/quran/presentation/quran_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "الأذكار",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: "القرآن",
          ),
        ],
      ),
    );
  }
}