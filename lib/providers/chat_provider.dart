import 'package:flutter/material.dart';
import '../models/message_model.dart';
import '../services/api_service.dart';

class ChatProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<ChatConversation> _conversations = [];
  List<Map<String, dynamic>> messages = [];
  bool _isLoading = false;
  String? _error;

  List<ChatConversation> get conversations => _conversations;
  List<Map<String, dynamic>> get messageList => messages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Load conversations
  Future<void> loadConversations() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _conversations = await _apiService.getConversations();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load messages for a conversation
  Future<void> loadMessages(String conversationId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      messages = await _apiService.getMessages(conversationId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Send message
  Future<void> sendMessage({
    required String text,
    String? imageUrl,
  }) async {
    try {
      final message = await _apiService.sendMessage(
        text: text,
        imageUrl: imageUrl,
      );
      messages.add(message);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Search conversations
  Future<void> searchConversations(String query) async {
    if (query.isEmpty) {
      await loadConversations();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      _conversations = await _apiService.searchChats(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
