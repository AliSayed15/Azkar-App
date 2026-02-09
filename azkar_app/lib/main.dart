import 'package:flutter/material.dart';
import 'core/services/theme_service.dart';
import 'package:azkar_app/features/azkar/presentation/azkar_home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeMode = await ThemeService.getThemeMode();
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
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
    await ThemeService.saveThemeMode(_themeMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Azkar App',
      themeMode: _themeMode,
      theme: ThemeService.lightTheme.copyWith(
        textTheme: ThemeService.lightTheme.textTheme.apply(
          fontFamily: 'Cairo',
        ),
      ),
      darkTheme: ThemeService.darkTheme.copyWith(
        textTheme: ThemeService.darkTheme.textTheme.apply(
          fontFamily: 'Cairo',
        ),
      ),
      home: AzkarHomePage(onToggleTheme: _toggleTheme),
    );
  }
}