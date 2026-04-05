import 'package:azkar_app/core/services/notification_service.dart';
import 'package:azkar_app/core/services/reminders_scheduler.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

Future<void> scheduleDailyAzkar() async {
  print('🔔 بدء جدولة إشعارات الأذكار اليومية...');

  // تهيئة نظام الإشعارات
  await NotificationsService.init();
  print('✅ تم تهيئة نظام الإشعارات');

  // تهيئة المناطق الزمنية
  tzdata.initializeTimeZones();
  final tz.Location local = tz.local;
  final now = tz.TZDateTime.now(local);

  print('⏰ التوقيت المحلي الحالي: $now');
  print('🌍 المنطقة الزمنية: ${local.name}');

  // قائمة الأذكار اليومية
  final reminders = [
    {
      'id': 1,
      'title': '🌅 أذكار الصباح',
      'body': 'حان وقت أذكار الصباح، لا تنسى قراءتها',
      'payload': 'أذكار الصباح',
      'hour': 7,
      'minute': 0,
    },
    {
      'id': 2,
      'title': '🌙 أذكار المساء',
      'body': 'حان وقت أذكار المساء، لا تنسى قراءتها',
      'payload': 'أذكار المساء',
      'hour': 19,
      'minute': 0,
    },
    {
      'id': 3,
      'title': '😴 أذكار النوم',
      'body': 'حان وقت أذكار النوم، لا تنسى قراءتها',
      'payload': 'أذكار النوم',
      'hour': 23,
      'minute': 0,
    },
    {
      'id': 4,
      'title': '🌄 أذكار الاستيقاظ',
      'body': 'حان وقت أذكار الاستيقاظ، لا تنسى قراءتها',
      'payload': 'أذكار الاستيقاظ',
      'hour': 6,
      'minute': 30,
    },
    {
      'id': 5,
      'title': '📖 أذكار عامة',
      'body': 'خذ دقيقة لقراءة بعض الأذكار العامة',
      'payload': 'أذكار عامة',
      'hour': 12,
      'minute': 0,
    },
    {
      'id': 6,
      'title': '📖 أذكار عامة',
      'body': 'وقت مناسب لقراءة الأذكار العامة',
      'payload': 'أذكار عامة',
      'hour': 17,
      'minute': 0,
    },
  ];

  // جدولة الإشعارات
  await RemindersScheduler.scheduleReminders(reminders);

  print('════════════════════════════════════════════════════');
  print('✅ تم جدولة جميع الإشعارات اليومية بنجاح!');
  print('📱 الإشعارات هتشتغل يومياً في نفس المواعيد');
  print('🌍 حسب التوقيت المحلي: ${local.name}');
  print('════════════════════════════════════════════════════');
}