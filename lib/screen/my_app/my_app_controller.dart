import 'dart:developer';
import 'dart:io';

import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/appointment_chat_screen/appointment_chat_screen_controller.dart';
import 'package:doctor_flutter/screen/message_chat_screen/message_chat_screen_controller.dart';
import 'package:doctor_flutter/service/api_service.dart';
import 'package:doctor_flutter/service/pref_service.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

class MyAppController extends GetxController {
  FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  PrefService prefService = PrefService();
  String languageCode = Platform.localeName.split('_')[0];

  @override
  void onInit() {
    log('onInit');
    fetchSettingData();
    AppBadgePlus.updateBadge(0);
    saveTokenUpdate();
    super.onInit();
  }

  void fetchSettingData() {
    ApiService.instance.fetchGlobalSettings().then((value) {
      dollar = value.data?.currency == null || value.data!.currency!.isEmpty
          ? '\$'
          : (value.data?.currency ?? '\$');
    });
  }

  void saveTokenUpdate() async {
    await firebaseMessaging.subscribeToTopic(ConstRes.subscribeTopic);
    if (Platform.isAndroid) {
      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    } else {
      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            sound: true,
          );
    }
    AndroidNotificationChannel channel = AndroidNotificationChannel(
      androidChannelId, // id
      S.current.doctor, // title
      playSound: true,
      enableLights: true,
      enableVibration: true,
      importance: Importance.max,
    );

    /// Required to display a heads up notification (For iOS)
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
            alert: true, badge: false, sound: true);

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
            requestAlertPermission: true,
            requestSoundPermission: true,
            requestBadgePermission: false);

    const InitializationSettings initializationSettings =
        InitializationSettings(
            android: initializationSettingsAndroid,
            iOS: initializationSettingsIOS);

    flutterLocalNotificationsPlugin.initialize(
        settings: initializationSettings);

    FirebaseMessaging.onMessage.listen(
      (RemoteMessage message) {
        if (message.data[nNotificationType] == '0') {
          if (message.data[nSenderId] != MessageChatScreenController.senderId) {
            showNotification(
                channel: channel,
                notification: message.data,
                remoteNotification: message.notification);
          }
          return;
        }
        if (message.data[nNotificationType] == '1') {
          if (message.data[nAppointmentId] !=
              AppointmentChatScreenController.appointmentId) {
            showNotification(
                channel: channel,
                notification: message.data,
                remoteNotification: message.notification);
          }
          return;
        }
        showNotification(
            channel: channel,
            notification: message.data,
            remoteNotification: message.notification);
      },
    );
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  void showNotification(
      {Map<String, dynamic>? notification,
      required AndroidNotificationChannel channel,
      required RemoteNotification? remoteNotification}) {
    flutterLocalNotificationsPlugin.show(
      id: 1,
      title: notification?[nTitle] ?? remoteNotification?.title,
      body: notification?[nBody] ?? remoteNotification?.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(channel.id, channel.name,
            importance: channel.importance),
        iOS: const DarwinNotificationDetails(
          presentSound: true,
          presentAlert: true,
          presentBadge: false,
        ),
      ),
    );
  }
}
