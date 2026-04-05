import 'package:flutter/material.dart';
import 'package:azkar_app/data/adhkar_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GeneralAzkarPage extends StatefulWidget {
  const GeneralAzkarPage({super.key});

  @override
  State<GeneralAzkarPage> createState() => _GeneralAzkarPageState();
}

class _GeneralAzkarPageState extends State<GeneralAzkarPage> {
  Map<String, int> counters = {};

  @override
  void initState() {
    super.initState();
    _loadCounters();
  }

  /// تحميل العدادات من SharedPreferences
  Future<void> _loadCounters() async {
    final prefs = await SharedPreferences.getInstance();
    for (var zekr in AdhkarData.generalAzkar) {
      counters[zekr.id] = prefs.getInt("general_${zekr.id}") ?? 0;
    }
    setState(() {});
  }

  /// حفظ عداد معين
  Future<void> _saveCounter(String id, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("general_$id", value);
  }

  void increment(String id) {
    setState(() {
      counters[id] = (counters[id] ?? 0) + 1;
    });
    _saveCounter(id, counters[id]!);
  }

  void reset(String id) {
    setState(() {
      counters[id] = 0;
    });
    _saveCounter(id, 0);
  }

  @override
  Widget build(BuildContext context) {
    final generalAzkar = AdhkarData.generalAzkar;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF01565D), // اللون الموحد
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "الأذكار العامة",
          style: TextStyle(
            fontFamily: 'Cairo',
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: Stack(
        children: [
          // الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/rty.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // المحتوى
          ListView.builder(
            itemCount: generalAzkar.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final zekr = generalAzkar[index];
              final current = counters[zekr.id] ?? 0;

              return Card(
                color: Colors.green.shade50, // أخضر فاتح موحد
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.green.shade200, width: 1),
                ),
                margin: const EdgeInsets.symmetric(vertical: 10),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        zekr.text,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 16,
                          color: Colors.black87,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "✅ أنجزت: $current / ${zekr.count}",
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14,
                          color: Colors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: current >= zekr.count
                                  ? Colors
                                        .green
                                        .shade400 // لون مختلف عند الاكتمال
                                  : const Color(0xFF01565D),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: current < zekr.count
                                ? () => increment(zekr.id)
                                : null,
                            child: Text(
                              current >= zekr.count ? "اكتمل" : "تسبيح",
                              style: const TextStyle(fontFamily: 'Cairo'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(
                              Icons.refresh,
                              color: Color(0xFF01565D),
                            ),
                            onPressed: () => reset(zekr.id),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
