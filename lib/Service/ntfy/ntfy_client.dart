import 'package:ntfluttery/ntfluttery.dart';

abstract class INtfyClient {
  Future<dynamic> getMessages(String tag);
  Future<void> unsubscribe(String tag);
  Future<void> sendNotification(String tag, String title, String message);
}

class NtfyClient implements INtfyClient {
  final NtflutteryService _ntfyClient;

  NtfyClient()
      : _ntfyClient = NtflutteryService(
    credentials: Credentials(username: 'Luvidev', password: '123456'),
  );

  @override
  Future<dynamic> getMessages(String tag) async {
    final url = 'https://ntfy.sh/$tag/json?poll=1';
    final result = await _ntfyClient.get(url);
    return result;
  }

  @override
  Future<void> unsubscribe(String tag) async {
    // Lógica para desinscrever da tag, se necessário.
    print('Desinscrito da tag $tag');
  }

  @override
  Future<void> sendNotification(String tag, String title, String message) async {
    // Lógica para enviar a notificação.
    print('Enviando notificação: $title - $message');
  }
}
