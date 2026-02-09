import 'package:flutter/material.dart';
import 'package:azkar_app/features/azkar/presentation/morning_azkar_page.dart';
import 'package:azkar_app/features/azkar/presentation/evening_azkar_page.dart';
import 'package:azkar_app/features/azkar/presentation/sleep_azkar_page.dart';
import 'package:azkar_app/features/azkar/presentation/general_azkar_page.dart';

class AzkarCategoriesPage extends StatelessWidget {
  const AzkarCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        "title": "أذكار الصباح",
        "icon": Icons.wb_sunny,
        "page": const MorningAzkarPage(),
      },
      {
        "title": "أذكار المساء",
        "icon": Icons.nightlight_round,
        "page": const EveningAzkarPage(),
      },
      {
        "title": "أذكار النوم",
        "icon": Icons.bedtime,
        "page": const SleepAzkarPage(),
      },
      {
        "title": "الأذكار العامة",
        "icon": Icons.star,
        "page": const GeneralAzkarPage(),
      },
    ];

    return Scaffold(
  appBar: AppBar(
    backgroundColor: const Color(0xFF01444c), // اللون الجديد
    elevation: 0,
    centerTitle: true,
    title: const Text(
      "الأذكار",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 26,
      ),
    ),
  ),
  body: Stack(
    children: [
      // الخلفية (صورة بطابع أخضر)
      Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/rty.jpg"), // الخلفية الخضراء
            fit: BoxFit.cover,
          ),
        ),
      ),
      // المحتوى فوق الخلفية
      Column(
        children: [
          const SizedBox(height: 20), // مسافة إضافية بين العنوان والمربعات
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: categories.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final category = categories[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => category["page"] as Widget),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.green.shade300,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          category["icon"] as IconData,
                          size: 32,
                          color: Colors.green.shade700,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            category["title"] as String,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios,
                            size: 18, color: Colors.grey),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ],
  ),
);
  }
}