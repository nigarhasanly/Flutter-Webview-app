import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  NotificationCubit() : super(NotificationInitial());

  Future<void> initialize() async {
    await _setupLocalNotifications();
    final settings = await _messaging.requestPermission(alert: true, badge: true, sound: true);

    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      emit(NotificationPermissionDenied());
      return;
    }

    final token = await _messaging.getToken();
    print("FCM Token: $token"); 
    emit(NotificationReady(fcmToken: token));

    FirebaseMessaging.onMessage.listen((message) {
      _showLocalNotification(message);
      _emitReceived(message);
    });
  }

  Future<void> _setupLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    await _localNotifications.initialize(const InitializationSettings(android: androidSettings, iOS: iosSettings));
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;
    await _localNotifications.show(notification.hashCode, notification.title, notification.body, 
    const NotificationDetails(android: AndroidNotificationDetails('main_channel', 'Main Notifications', importance: Importance.max)));
  }

  void _emitReceived(RemoteMessage message) {
    emit(NotificationReceived(
      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      urlToOpen: message.data['url'],
    ));
  }
}