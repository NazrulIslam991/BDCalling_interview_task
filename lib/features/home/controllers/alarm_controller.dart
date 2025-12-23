import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../helpers/sharedpreferences_helper/alarm_storage.dart';

class AlarmController extends GetxController {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  var alarms = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeNotifications();
    _loadAlarms();
  }

  /// Load alarms from shared preferences
  void _loadAlarms() async {
    try {
      List<Map<String, dynamic>> savedAlarms = await AlarmStorage.loadAlarms();
      if (savedAlarms.isNotEmpty) {
        alarms.addAll(savedAlarms);
      } else {
        alarms.addAll([
          {"time": "7:10 PM", "date": _getToday(), "status": true},
          {"time": "6:55 PM", "date": _getToday(), "status": true},
        ]);
      }
    } catch (e) {
      //print("Error loading alarms: $e");
    }
  }

  /// Get today's date in a readable format
  String _getToday() {
    try {
      return DateFormat('EEE, d MMM yyyy').format(DateTime.now());
    } catch (e) {
      //print("Error formatting date: $e");
      return "Unknown Date";
    }
  }

  /// Initialize notifications
  void _initializeNotifications() async {
    try {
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
        onDidReceiveNotificationResponse: (response) {
          //print("Notification clicked: ${response.payload}");
        },
      );
    } catch (e) {
      // print("Error initializing notifications: $e");
    }
  }

  /// Check notification permission
  Future<void> _checkPermission() async {
    try {
      var status = await Permission.notification.status;
      if (!status.isGranted) {
        await Permission.notification.request();
      }
    } catch (e) {
      //print("Error checking permission: $e");
    }
  }

  /// Add a new alarm
  void addAlarm(TimeOfDay time) {
    try {
      final formattedTime = time.format(Get.context!);
      Map<String, dynamic> newAlarm = {
        "time": formattedTime,
        "date": _getToday(),
        "status": true,
      };
      alarms.add(newAlarm);
      AlarmStorage.saveAlarms(alarms);
    } catch (e) {
      //print("Error adding alarm: $e");
    }
  }

  /// Toggle the status of an alarm
  void toggleAlarm(int index, bool value) async {
    try {
      await _checkPermission();
      alarms[index]['status'] = value;
      alarms.refresh();
      AlarmStorage.saveAlarms(alarms);

      if (!value) {
        _showAlarmOffNotification(alarms[index]);
      }
    } catch (e) {
      //print("Error toggling alarm: $e");
    }
  }

  ///Show alarm for notifications
  Future<void> _showAlarmOffNotification(Map<String, dynamic> alarm) async {
    try {
      int id = alarms.indexOf(alarm) + 1000;

      await flutterLocalNotificationsPlugin.show(
        id,
        'Alarm Off',
        'Alarm at ${alarm['time']} has been turned off.',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'alarm_off_channel',
            'Alarm Off Notifications',
            importance: Importance.high,
            priority: Priority.high,
            playSound: true,
            enableVibration: true,
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentSound: true,
          ),
        ),
      );
    } catch (e) {
      //print("Error showing notification: $e");
    }
  }
}
