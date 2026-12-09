import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../model/notification_model.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);

    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('Permissão concedida');
    } else {
      print('Permissão negada');
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Recebeu uma mensagem em primeiro plano: ${message.messageId}');
      _showNotification(NotificationModel(
        title: message.notification?.title ?? '',
        body: message.notification?.body ?? '',
        payload: message.data['payload'] ?? '',
      ));
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Mensagem aberta a partir da notificação: ${message.messageId}');
      _handleMessage(message);
    });

    String? token = await _firebaseMessaging.getToken();
    print('FCM Token: $token');
  }

  Future<void> _showNotification(NotificationModel model) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'default_channel_id',
      'default_channel_name',
      channelDescription: 'default_channel_description',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: false,
    );

    const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);

    await _flutterLocalNotificationsPlugin.show(
      0,
      model.title,
      model.body,
      platformChannelSpecifics,
      payload: model.payload,
    );
  }

  void _handleMessage(RemoteMessage message) {
    // Ações específicas quando o usuário abre o app a partir de uma notificação
  }

  Future<void> subscribeToTags(List<String> tags) async {
    for (String tag in tags) {
      await _firebaseMessaging.subscribeToTopic(tag);
      print('Inscrito no tópico: $tag');
    }
  }

  Future<void> unsubscribeFromTags(List<String> tags) async {
    for (String tag in tags) {
      await _firebaseMessaging.unsubscribeFromTopic(tag);
      print('Desinscrito do tópico: $tag');
    }
  }
}
