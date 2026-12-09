// main.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:workmanager/workmanager.dart';
import 'Service/NotificationFireSevice.dart';
import 'Service/TagProvider.dart';
import 'Service/WebSocketService.dart';
import 'Service/DeviceIdService.dart';
import 'controller/notification_controller.dart';
import 'utils/constants/routes.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:provider/provider.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    await Firebase.initializeApp();

    final urls = ["wss://example.com/websocket"];
    final webSocketService = WebSocketService(urls);

    final notificationService = NotificationService();
    final notificationController = NotificationController(notificationService: notificationService);
    await notificationController.initialize();

    webSocketService.messages.listen((message) {
      if (!message.contains('result: success, dartTask:') &&
          !message.contains('event: open') &&
          !message.contains('reconnecting') &&
          !message.contains('connection closed')) {
        // notificationService.showNotification(
        //   "Mensagem Recebida",
        //   message,
        // );
      }
    });

    return Future.value(true);
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  Workmanager().initialize(callbackDispatcher, isInDebugMode: true);

  String deviceId = await DeviceIdService.getDeviceId();
  print('ID do dispositivo: $deviceId');

  final notificationService = NotificationService();
  final notificationController = NotificationController(notificationService: notificationService);
  await notificationController.initialize();

  NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );
  print('Permissão para notificações: ${settings.authorizationStatus}');

  Workmanager().registerOneOffTask(
    "webSocketReconnectTask",
    "webSocketReconnect",
    initialDelay: Duration(minutes: 15),
    inputData: <String, dynamic>{"dataKey": "dataValue"},
  );

  runApp(MyApp(deviceId: deviceId));
}

class MyApp extends StatelessWidget {
  final String deviceId;

  MyApp({required this.deviceId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TagProvider(),
      child: MaterialApp(
        title: 'Ping Notify',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: PageRoutes.principal,
        onGenerateRoute: PageRoutes.generateRoute,
      ),
    );
  }
}
