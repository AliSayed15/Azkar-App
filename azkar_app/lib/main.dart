import 'package:flutter/material.dart';
import 'core/services/theme_service.dart';
import 'core/services/notification_service.dart';
import 'core/services/daily_azkar_scheduler.dart';
import 'package:azkar_app/features/azkar/presentation/azkar_home_page.dart';
import 'package:azkar_app/features/azkar/presentation/morning_azkar_page.dart';
import 'package:azkar_app/features/azkar/presentation/evening_azkar_page.dart';
import 'package:azkar_app/features/azkar/presentation/sleep_azkar_page.dart';
import 'package:azkar_app/features/azkar/presentation/azkar_categories_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة الثيم
  final themeMode = await ThemeService.getThemeMode();

  // تهيئة نظام الإشعارات
  await NotificationsService.init();

  // ✅ جدولة الأذكار اليومية (الصباح، المساء، العامة، النوم، الاستيقاظ)
  await scheduleDailyAzkar();

  runApp(AzkarApp(themeMode: themeMode));
}

class AzkarApp extends StatefulWidget {
  final ThemeMode themeMode;

  const AzkarApp({super.key, required this.themeMode});

  @override
  State<AzkarApp> createState() => _AzkarAppState();
}

class _AzkarAppState extends State<AzkarApp> {
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.themeMode;
  }

  void _toggleTheme() async {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
    await ThemeService.saveThemeMode(_themeMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Azkar App',
      navigatorKey: NotificationsService.navigatorKey,
      themeMode: _themeMode,
      theme: ThemeService.lightTheme.copyWith(
        textTheme: ThemeService.lightTheme.textTheme.apply(fontFamily: 'Cairo'),
      ),
      darkTheme: ThemeService.darkTheme.copyWith(
        textTheme: ThemeService.darkTheme.textTheme.apply(fontFamily: 'Cairo'),
      ),
      home: AzkarHomePage(onToggleTheme: _toggleTheme),
      routes: {
        '/azkar': (context) {
          final payload = ModalRoute.of(context)?.settings.arguments as String?;
          Widget page = const AzkarCategoriesPage(); // default
          if (payload != null) {
            switch (payload) {
              case 'أذكار الصباح':
                page = const MorningAzkarPage();
                break;
              case 'أذكار المساء':
                page = const EveningAzkarPage();
                break;
              case 'أذكار النوم':
                page = const SleepAzkarPage();
                break;
              case 'أذكار الاستيقاظ':
              default:
                page = const AzkarCategoriesPage();
                break;
            }
          }
          return page;
        },
      },
    );
  }
}