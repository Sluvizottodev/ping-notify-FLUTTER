import 'package:ntfluttery/ntfluttery.dart';
import 'ntfy_client.dart'; // Importando o Model

class NtfyService {
  final INtfyClient _ntfyClient;

  NtfyService({INtfyClient? ntfyClient})
      : _ntfyClient = ntfyClient ?? NtfyClient(); // Usando a implementação concreta por padrão

  Future<void> subscribeToTag(String tag) async {
    try {
      final result = await _ntfyClient.getMessages(tag);
      print('Mensagens recebidas: $result');
    } catch (e) {
      print('Falha ao inscrever na tag $tag: $e');
    }
  }

  Future<void> subscribeToTags(List<String> tags) async {
    for (String tag in tags) {
      await subscribeToTag(tag); // Inscreve-se em várias tags
    }
  }

  Future<void> unsubscribeFromTag(String tag) async {
    try {
      print('Desinscrito da tag $tag');
      await _ntfyClient.unsubscribe(tag); // Desinscreve-se de uma tag
    } catch (e) {
      print('Falha ao desinscrever da tag $tag: $e');
    }
  }

  Future<void> sendNotification(String tag, String title, String message) async {
    try {
      await _ntfyClient.sendNotification(tag, title, message); // Envia a notificação
      print('Notificação enviada para a tag $tag com título: $title e mensagem: $message');
    } catch (e) {
      print('Falha ao enviar notificação para a tag $tag: $e');
    }
  }
}
