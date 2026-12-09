import '../Service/NotificationFireSevice.dart';

class NotificationController {
  final NotificationService notificationService;

  NotificationController({required this.notificationService});

  Future<void> initialize() async {
    await notificationService.initialize();
  }

  Future<void> subscribeToTags(List<String> tags) async {
    await notificationService.subscribeToTags(tags);
  }

  Future<void> unsubscribeFromTags(List<String> tags) async {
    await notificationService.unsubscribeFromTags(tags);
  }
}
