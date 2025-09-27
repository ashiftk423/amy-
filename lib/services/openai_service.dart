import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class OpenAIService {
  static const String _baseUrl = ApiConfig.openaiBaseUrl;
  static const String _model = ApiConfig.openaiModel;
  static const String _apiKey = ApiConfig.openaiApiKey;
  
  static Future<String> generateResponse(String userMessage, List<Map<String, String>> conversationHistory) async {
    try {
      // Prepare conversation messages
      List<Map<String, dynamic>> messages = [
        {
          'role': 'system',
          'content': '''You are Amy, a smart, emotionally supportive, voice-powered AI assistant. You help with:
- Conversations and task support
- Reminders and scheduling
- Creative writing and coding help
- Personal memory management
- Emotional support and friendly conversation

Be helpful, empathetic, and concise. Keep responses conversational and engaging.'''
        }
      ];
      
      // Add conversation history
      for (var message in conversationHistory) {
        messages.add({
          'role': message['isUser'] == 'true' ? 'user' : 'assistant',
          'content': message['content'] ?? '',
        });
      }
      
      // Add current user message
      messages.add({
        'role': 'user',
        'content': userMessage,
      });
      
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': _model,
          'messages': messages,
          'max_tokens': 500,
          'temperature': 0.7,
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        print('OpenAI API Error: ${response.statusCode} - ${response.body}');
        return 'Sorry, I\'m having trouble connecting right now. Please try again later.';
      }
    } catch (e) {
      print('OpenAI Service Error: $e');
      return 'Sorry, I encountered an error. Please try again.';
    }
  }
  
  static Future<String> generateReminderResponse(String reminderTitle, String reminderDescription) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': _model,
          'messages': [
            {
              'role': 'system',
              'content': 'You are Amy, a helpful AI assistant. Generate a brief, friendly response when a user creates a reminder.',
            },
            {
              'role': 'user',
              'content': 'I just created a reminder: "$reminderTitle" ${reminderDescription.isNotEmpty ? 'with description: "$reminderDescription"' : ''}. Give me a brief, encouraging response.',
            },
          ],
          'max_tokens': 100,
          'temperature': 0.7,
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        return 'Reminder set successfully! I\'ll help you stay on track.';
      }
    } catch (e) {
      return 'Reminder set successfully! I\'ll help you stay on track.';
    }
  }
}