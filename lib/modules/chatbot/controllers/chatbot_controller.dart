import 'package:get/get.dart';
import '../../../service/api_service.dart';

class ChatbotController extends GetxController {
  final messages = <Map<String, String>>[
    {
      'role': 'bot',
      'text':
          'Hello! I am your AgriThec assistant. How can I help you with your greenhouse today?',
    },
  ].obs;

  final isTyping = false.obs;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    messages.add({'role': 'user', 'text': text});

    isTyping.value = true;
    try {
      final response = await ApiService.askQuestion(text);

      messages.add({
        'role': 'bot',
        'text':
            response['answer'] ??
            "Désolé, je ne peux pas répondre pour le moment.",
      });
    } catch (e) {
      messages.add({'role': 'bot', 'text': "Erreur de connexion à l'IA."});
    } finally {
      isTyping.value = false;
    }
  }
}
