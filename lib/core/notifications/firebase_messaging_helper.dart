// ignore_for_file: sdk_version_since

import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:makanah/core/blocks/notifications_count_cubit/notifications_count_cubit.dart';
import 'package:makanah/core/enums/notification.dart';
import 'package:makanah/core/navigator/named_routes.dart';
import 'package:makanah/core/navigator/navigator.dart';
import 'package:makanah/core/utilities/utils_functions/UtilsImports.dart';
import 'package:makanah/feature/logic/models/responses_models/order_model.dart';

import '../enums/order_type.dart';

part 'notifications_navigation.dart';

@pragma('vm:entry-point')
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  final payload = message.data;
  if (kDebugMode) {
    print('>>> Background Payload : $payload');
    print('>>> Background Notification data : ${message.notification?.toMap()}');
  }
}

class FirebaseMessagingHelper {
  static final FirebaseMessagingHelper instance = FirebaseMessagingHelper._internal();

  final _messaging = FirebaseMessaging.instance;

  late FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;
  static RemoteMessage? initialMessage;

  late AndroidNotificationChannel channel;

  FirebaseMessagingHelper._internal() {
    _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  }

  void initialize() async {
    final token = await _messaging.getToken();

    if (kDebugMode) {
      print('Messaging token: $token');
    }

    channel = const AndroidNotificationChannel(
      'com.aait.makanahprovider',
      'Makana Stylist',
      importance: Importance.high,
      enableLights: true,
      enableVibration: true,
    );
    await Future.wait([
      getInitialMessage(),
      createNotificationChannel(channel),
      _configureNotifications(),
      _requestPermissions(),
    ]);
  }

  Future<RemoteMessage?> getInitialMessage() async => initialMessage = await _messaging.getInitialMessage();

  Future<void> _requestPermissions() async {
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (kDebugMode) {
      print('User granted permission: ${settings.authorizationStatus}');
    }

    _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    _flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
  }

  Future<void> _configureNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings("@drawable/ic_stat_name");
    const DarwinInitializationSettings initializationSettingsIOS = DarwinInitializationSettings();
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (response) {
        if (response.payload == null) return;

        final data = json.decode(response.payload!);
        final type = Notification.getById(int.parse(data['type']));
        Go.navigatorKey.currentContext!.read<NotificationsCountCubit>().decrementNotificationsCount();
        NotificationNavigationHelper.handleReceivedNotification(type, data);
      },
    );
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      final type = Notification.getById(int.parse(event.data['type']));
      Go.navigatorKey.currentContext!.read<NotificationsCountCubit>().decrementNotificationsCount();
      NotificationNavigationHelper.handleReceivedNotification(type, event.data);
    });
  }

  void _handleForegroundMessage(RemoteMessage message) async {
    final notificationTitle = message.notification?.title ?? 'Makana Stylist';
    final notificationBody = message.notification?.body ?? '';
    final payload = jsonEncode(message.data);

    if (kDebugMode) {
      print('>>> Foreground Notification data : ${message.notification?.toMap()}');
    }
    Go.navigatorKey.currentContext!.read<NotificationsCountCubit>().incrementNotificationsCount();
    await _showNotification(title: notificationTitle, body: notificationBody, payload: payload);
    final type = Notification.getById(int.parse(message.data['type'] ?? '0'));
    if (type == Notification.blockUser) {
      if (Go.navigatorKey.currentContext != null) {
        Utils.unAuthFunc(Go.navigatorKey.currentContext!);
      }
    }
  }

  Future<void> createNotificationChannel(AndroidNotificationChannel channel) async {
    return await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> _showNotification({
    int id = 0,
    required String title,
    required String body,
    String? payload,
  }) async {
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channel.id,
      channel.name,
      importance: Importance.max,
      priority: Priority.high,
    );
    const iOSPlatformChannelSpecifics = DarwinNotificationDetails();
    final platformChannelSpecifics = NotificationDetails(android: androidPlatformChannelSpecifics, iOS: iOSPlatformChannelSpecifics);
    await _flutterLocalNotificationsPlugin.show(id, title, body, platformChannelSpecifics, payload: payload);
  }

  Future<void> unsubscribeFromTopic(String topic) async => await _messaging.unsubscribeFromTopic(topic);

  Future<void> subscribeToTopic(String topic) async => await _messaging.subscribeToTopic(topic);
}
