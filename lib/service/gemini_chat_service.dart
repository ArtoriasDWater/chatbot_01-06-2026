import 'chat_services.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiChatService implements ChatServices {
  final String apiKey;
  late final GenerativeModel _model;
  late final ChatSession _chat;

  GeminiChatService({required this.apiKey}) {
    _model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);
    _chat = _model.startChat();
  }

  @override
  Future<String> sendMessage(String message) async {
    try {
      final response = await _chat.sendMessage(Content.text(message));
      return response.text ?? 'Lo siento no puedo procesar el texto';
    } catch (e) {
      throw Exception('Error al comunicarse con Gemini. Detalles: $e');
    }
  }
}
