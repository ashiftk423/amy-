import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';
import '../services/openai_service.dart';

class ChatProvider with ChangeNotifier {
  List<ChatMessage> _messages = [];
  bool _isLoading = false;
  String? _error;

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void addMessage(ChatMessage message) {
    _messages.add(message);
    notifyListeners();
  }

  void addUserMessage(String content) {
    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isUser: true,
      timestamp: DateTime.now(),
    );
    addMessage(message);
  }

  void addAIMessage(String content) {
    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isUser: false,
      timestamp: DateTime.now(),
    );
    addMessage(message);
  }
Future<void> sendMessage(String content) async {
  if (content.trim().isEmpty) return;

  // Add user message
  addUserMessage(content);
  
  // Set loading state
  _isLoading = true;
  _error = null;
  notifyListeners();

  try {
    // Prepare conversation history for context
    List<Map<String, String>> conversationHistory = [];
    for (var message in _messages.take(_messages.length - 1)) {
      conversationHistory.add({
        'content': message.content,
        'isUser': message.isUser.toString(),
      });
    }

    // 🧠 Get AI response from OpenAI
    final aiResponse = await OpenAIService.generateResponse(content, conversationHistory);
    
    // Add AI response
    addAIMessage(aiResponse);
  } catch (e) {
    _error = 'Failed to get response: $e';
    debugPrint('Chat error: $_error');
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

  void clearMessages() {
    _messages.clear();
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
} 