import 'package:amy/services/ollama_service.dart';
import 'package:flutter/foundation.dart';
import '../models/reminder.dart';
import '../services/openai_service.dart';

class ReminderProvider with ChangeNotifier {
  List<Reminder> _reminders = [];
  bool _isLoading = false;
  String? _error;

  List<Reminder> get reminders => _reminders;
  List<Reminder> get activeReminders => _reminders.where((r) => !r.isCompleted).toList();
  List<Reminder> get completedReminders => _reminders.where((r) => r.isCompleted).toList();
  bool get isLoading => _isLoading;
  String? get error => _error;

  void addReminder(String title, String description, DateTime scheduledTime) {
    final reminder = Reminder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      scheduledTime: scheduledTime,
      createdAt: DateTime.now(),
      isCompleted: false,
    );
    
    _reminders.add(reminder);
    _error = null;
    notifyListeners();
    
    // Generate AI response for the reminder
    _generateReminderResponse(title, description);
  }

 Future<void> _generateReminderResponse(String title, String description) async {
  try {
    final userMessage = "Create a reminder titled '$title' with description '$description'";
    final response = await OllamaService.generateResponse(userMessage);
    debugPrint('AI Response for reminder: $response');
    // You could add this response to the chat or show it as a notification
  } catch (e) {
    debugPrint('Failed to generate reminder response: $e');
  }
}


  void updateReminder(String id, String title, String description, DateTime scheduledTime) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      _reminders[index] = _reminders[index].copyWith(
        title: title,
        description: description,
        scheduledTime: scheduledTime,
      );
      _error = null;
      notifyListeners();
    }
  }

  void toggleReminderCompletion(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      _reminders[index] = _reminders[index].copyWith(
        isCompleted: !_reminders[index].isCompleted,
      );
      notifyListeners();
    }
  }

  void deleteReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  void clearCompletedReminders() {
    _reminders.removeWhere((r) => r.isCompleted);
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
} 