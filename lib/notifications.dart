import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'main.dart'; // navigatorKey ke liye import
import 'message.dart';

class Notifications {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// 🔹 Ask permission
  Future<void> requestNotificationPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("✅ User granted permission");
    } else {
      print("❌ User denied permission");
    }
  }

  /// 🔹 Initialize Local Notification
  Future<void> initLocalNotification() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings();

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // 👉 Jab user notification pe click kare
        if (response.payload != null) {
          _handleRedirect(response.payload!);
        }
      },
    );

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  /// 🔹 Foreground messages
  void firebaseInit() {
    FirebaseMessaging.onMessage.listen((message) {
      if (kDebugMode) {
        print("📩 Foreground message: ${message.data}");
      }
      showNotification(message);
    });
  }

  /// 🔹 Background / App Terminated click handle
  void setupInteractedMessage() {
    // App terminate se open hua
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        _handleRedirect(message.data['type'] ?? '');
      }
    });

    // App background me tha aur notification click hua
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _handleRedirect(message.data['type'] ?? '');
    });
  }

  /// 🔹 Show local notification
  Future<void> showNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      channelDescription: 'This channel is used for important notifications.',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      0,
      message.notification?.title ?? '',
      message.notification?.body ?? '',
      notificationDetails,
      payload: message.data['type'], // 👈 payload add kiya
    );
  }

  /// 🔹 Device Token
  Future<String?> getDeviceToken() async {
    try {
      final token = await messaging.getToken();
      print("📱 Device Token: $token");
      return token;
    } catch (e) {
      print("Error getting FCM token: $e");
      return null;
    }
  }

  /// 🔹 Token refresh
  void isTokenRefresh() {
    messaging.onTokenRefresh.listen((event) {
      print('🔄 Token refreshed: $event');
    });
  }

  /// 🔹 Redirect function
  void _handleRedirect(String type) {
    if (type == "msj") {
      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => const MessageScreen()),
      );
    }
  }
}
