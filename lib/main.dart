import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'bildirim.dart';
import 'screens/dil_secim.dart';
import 'l10n/app_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/home/home.dart';
import 'models/task.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Future<void> requestNotificationPermission() async {
    if (await Permission.notification.isDenied) {
      final result = await Permission.notification.request();
      debugPrint("Notification permission result: $result");
    }
  }

  // ✅ Hive kutuları
  await Hive.initFlutter();
  await Hive.openBox('notBox');
  await Hive.openBox('tasksBox');
  await Hive.openBox('settingsBox');
  await initNotifications();

  // ✅ Zaman dilimleri
  tz.initializeTimeZones();

  // ✅ Android 13+ için bildirim izni
  if (Platform.isAndroid) {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (androidInfo.version.sdkInt >= 33) {
      final status = await Permission.notification.status;
      if (status.isDenied || status.isRestricted) {
        try {
          final result = await Permission.notification.request();
          debugPrint("Notification permission result: $result");
        } catch (e) {
          debugPrint("Notification permission not available: $e");
        }
      }
    }
  }

  // ✅ Dikey kullanım
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    _loadLocale();
  }

  void _loadLocale() {
    final box = Hive.box('settingsBox');
    final String? langCode = box.get('language');
    if (langCode != null) {
      _locale = Locale(langCode);
    }
  }

  void setLocale(Locale locale) {
    final box = Hive.box('settingsBox');
    box.put('language', locale.languageCode);

    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      debugShowCheckedModeBanner: false,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return child!;
      },
      home: _locale == null
          ? LanguageSelectionPage(onLanguageSelected: setLocale)
          : Home(setLocale: setLocale),
    );
  }
}

/// ✅ Basit bildirim gönderme fonksiyonu
Future<void> showNotification(String title, String body) async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
  AndroidNotificationDetails(
    'default_channel', // Kanal ID
    'Genel Bildirimler', // Kanal adı
    channelDescription: 'Uygulama bildirimleri için varsayılan kanal',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
  );

  const NotificationDetails platformChannelSpecifics =
  NotificationDetails(android: androidPlatformChannelSpecifics);

  await flutterLocalNotificationsPlugin.show(
    0,
    title,
    body,
    platformChannelSpecifics,
  );
}

/// ✅ Görev için zamanlanmış bildirim
Future<void> scheduleCustomNotification({
  required int id,
  required String title,
  required String body,
  required DateTime scheduledTime,
}) async {
  final tzDateTime = tz.TZDateTime.from(scheduledTime, tz.local);

  if (tzDateTime.isBefore(tz.TZDateTime.now(tz.local))) return;

  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'reminder_channel',
    'Reminder Notifications',
    channelDescription: 'Görev başlamadan önceki hatırlatmalar',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
  );

  const NotificationDetails platformDetails = NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.zonedSchedule(
    id,
    title,
    body,
    tzDateTime,
    platformDetails,
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    matchDateTimeComponents: DateTimeComponents.dateAndTime,
  );
}
