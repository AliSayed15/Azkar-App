import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:azkar_app/main.dart';

void main() {
  testWidgets('App loads and shows categories', (WidgetTester tester) async {
    // بناء التطبيق
    await tester.pumpWidget(const AzkarApp(themeMode: ThemeMode.light));

    // التحقق من وجود عنوان الصفحة الرئيسية
    expect(find.text('الأذكار'), findsOneWidget);

    // التحقق من وجود الأقسام الأربعة
    expect(find.text('الأذكار العامة'), findsOneWidget);
    expect(find.text('أذكار الصباح'), findsOneWidget);
    expect(find.text('أذكار المساء'), findsOneWidget);
    expect(find.text('أذكار النوم'), findsOneWidget);
  });

  testWidgets('Navigate to Morning Azkar page', (WidgetTester tester) async {
    await tester.pumpWidget(const AzkarApp(themeMode: ThemeMode.light));

    // اضغط على قسم أذكار الصباح
    await tester.tap(find.text('أذكار الصباح'));
    await tester.pumpAndSettle();

    // تحقق من وجود عنوان صفحة أذكار الصباح
    expect(find.text('أذكار الصباح'), findsOneWidget);
  });

  testWidgets('Navigate to Evening Azkar page', (WidgetTester tester) async {
    await tester.pumpWidget(const AzkarApp(themeMode: ThemeMode.light));

    // اضغط على قسم أذكار المساء
    await tester.tap(find.text('أذكار المساء'));
    await tester.pumpAndSettle();

    // تحقق من وجود عنوان صفحة أذكار المساء
    expect(find.text('أذكار المساء'), findsOneWidget);
  });

  testWidgets('Navigate to Sleep Azkar page', (WidgetTester tester) async {
    await tester.pumpWidget(const AzkarApp(themeMode: ThemeMode.light));

    // اضغط على قسم أذكار النوم
    await tester.tap(find.text('أذكار النوم'));
    await tester.pumpAndSettle();

    // تحقق من وجود عنوان صفحة أذكار النوم
    expect(find.text('أذكار النوم'), findsOneWidget);
  });
}