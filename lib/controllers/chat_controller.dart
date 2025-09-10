import 'package:get/get.dart';
import '../models/message.dart';

class ChatController extends GetxController {
  var messages = <Message>[].obs;

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    messages.add(Message(text: text, isUser: true));

    Future.delayed(const Duration(seconds: 1), () {
      messages.add(Message(text: _generateResponse(text), isUser: false));
    });
  }

  String _generateResponse(String userText) {
    if (userText.contains("amor")) {
      return "💖 Veo un romance en tu futuro cercano...";
    } else if (userText.contains("trabajo")) {
      return "💼 El éxito laboral se acerca si mantienes la disciplina.";
    } else if (userText.contains("suerte")) {
      return "🍀 Hoy la suerte está de tu lado, aprovecha las oportunidades.";
    } else {
      return "🔮 El universo guarda secretos... pero veo cosas positivas para ti.";
    }
  }
}
